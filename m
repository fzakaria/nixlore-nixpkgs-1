From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/caddy: Caddy puts state in /var/lib/caddy/{.local/share/caddy,.config/caddy}
Date: Fri, 26 Apr 2024 18:00:02 +0000
Message-ID: <289153.c2079840521@nixpkgs.nixlore.dev>
In-Reply-To: <289153@nixpkgs.nixlore.dev>
References: <289153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289153#issuecomment-2079840521
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `XDG_DATA_HOME=/var/lib/caddy/data` means that the data would be in `/var/lib/caddy/data/caddy` which is pretty weird too.
I'm not really sure if this is a good idea, but we could do like this:
```nix
systemd.services.caddy = {
  environment = {
    XDG_DATA_HOME = "/var/lib";
    XDG_CONFIG_HOME = "/var/lib";
  };
};
```
Then data will be stored directly in the `/var/lib/caddy`.
This would imply removal of the ability to override the state dir location, I don't think that's much of a loss.
`XDG_CONFIG_HOME` can be removed if we somehow set `persist_config off`.

Would be nice if caddy added some other way to set state directory, some special env variable that takes precedence over the XDG directories would be good, like the one in caddy v1.

According to the `man systemd.exec` systemd sets `$STATE_DIRECTORY` env variable automatically depending on the `StateDirectory` service entry, caddy can add support for it, preferring it over XDG dirs, but it means that they will have to do migrations on their side, has benefit as the other distros will have the same location too then. It will make using caddy marginally more difficult in another service I would imagine, like if some other app that stores it's data in the /var/lib launches caddy, does anyone do that?

Also note that caddy is not the only service that creates dot dirs like that, here are some examples from my own server:

```
~ 
! l /var/lib/jibri 
total 44K
drwxr-xr-x 3 993 990 4.0K Feb 18  2022 .cache
drwx------ 4 993 990 4.0K Feb 18  2022 .config
drwx------ 2 993 990 4.0K Feb 18  2022 .icewm
drwx------ 3 993 990 4.0K Feb 18  2022 .pki
-rw-r--r-- 1 993 990  552 Feb 18  2022 .asoundrc
-rw-r--r-- 1 993 990   16 Feb 18  2022 icewm.preferences
-rw-r--r-- 1 993 990   10 Feb 18  2022 jibri.conf
-rw-r--r-- 1 993 990 1.7K Feb 18  2022 logging.properties
-rw-r--r-- 1 993 990  490 Feb 18  2022 pjsua.config
-rw-r--r-- 1 993 990 6.7K Feb 18  2022 xorg-video-dummy.conf

~ 
! l /var/lib/acme 
total 12K
drwxr-xr-x 4 acme acme 4.0K Aug 31  2021 .lego
drwxr-x--- 2 acme acme 4.0K Aug 21  2021 .minica
drwxr-x--- 2 acme acme 4.0K Mar 28 16:24 redpilled.dev

~ 
! l /var/lib/terraria 
total 8.0K
drwxr-xr-x 3 terraria terraria 4.0K Jan 20 14:06 .local
drwxr-xr-x 2 terraria terraria 4.0K Apr 26 15:44 worlds
```

That's just a minority of services though, and that is not the correct convention.
Actual convention is described in the `man file-hierarchy` or `man hier`, you can read it here: https://man7.org/linux/man-pages/man7/file-hierarchy.7.html
You can clearly see it being split into "user packages" and "system packages".

For NixOS we would need to support both options at the same time, choosing which one to use depending on the `system.stateVersion`, and will optionally need to provide migrations, sometime later we can remove that logic.

So overall this is not exactly a trivial change for something so trivial.
