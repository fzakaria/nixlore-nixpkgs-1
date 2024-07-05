From: "SmolPatches" <SmolPatches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.deluge cannot produce(working) deluged / delugeweb systemd services
Date: Fri, 05 Jul 2024 02:22:35 +0000
Message-ID: <315217.c2209882055@nixpkgs.nixlore.dev>
In-Reply-To: <315217@nixpkgs.nixlore.dev>
References: <315217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315217#issuecomment-2209882055
X-GitHub-Login: SmolPatches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The [Deluge documentation](https://dev.deluge-torrent.org/wiki/UserGuide/Authentication) says
> 
> > There should always be a 'localclient' entry for use by the UIs running locally by your user.
> 
> It seems that if the auth file does not contain a 'localclient' entry, deluge will attempt to add it, but since files created with `builtins.toFile` are readonly, this fails. By manually adding the 'localclient' entry to the auth file, the deluge service works again.
> 
> ```
>       authFile = let deluge_auth_file = (builtins.toFile "auth" ''
>       localclient:password321:10
>       nixxy:password123:5
>       ''); in deluge_auth_file;
> ```
> 
> [liamwb](https://github.com/liamwb)'s issue seems to be a different one.

Thanks alot, your recommendation helped! Now the original issue is remedied, I now I have a similar issue to liamwb's where the service cannot write to /var/lib/deluge/.config cannot be written to due permission errors.
```
deluged.service - Deluge BitTorrent Daemon
     Loaded: loaded (/etc/systemd/system/deluged.service; enabled; preset: enabled)
     Active: active (running) since Wed 2024-07-03 22:42:22 EDT; 23h ago
   Main PID: 1013 (..deluged-wrapp)
         IP: 0B in, 0B out
         IO: 32.1M read, 12.0K written
      Tasks: 5 (limit: 17855)
     Memory: 74.9M
        CPU: 2min 25.395s
     CGroup: /system.slice/deluged.service
             └─1013 /nix/store/y0v7086iqc3gwir0vf67jwy31aqk3zpx-python3-3.11.8/bin/python3.11 /nix/store/bazg52ja240d6psfx19y0hdpr7rj3g07->

Jul 03 22:42:23 homelab deluged[1013]:     current.result = callback(  # type: ignore[misc]
Jul 03 22:42:23 homelab deluged[1013]:   File "/nix/store/czds2hrgxh9x3m9p1r4yzp1f5zzhpsi1-python3.11-twisted-23.8.0/lib/python3.11/site-p>
Jul 03 22:42:23 homelab deluged[1013]:     return callable(*args, **kw)
Jul 03 22:42:23 homelab deluged[1013]:   File "/nix/store/bazg52ja240d6psfx19y0hdpr7rj3g07-python3.11-deluge-gtk-2.1.1/lib/python3.11/site>
Jul 03 22:42:23 homelab deluged[1013]:     self.__load_auth_file()
Jul 03 22:42:23 homelab deluged[1013]:   File "/nix/store/bazg52ja240d6psfx19y0hdpr7rj3g07-python3.11-deluge-gtk-2.1.1/lib/python3.11/site>
Jul 03 22:42:23 homelab deluged[1013]:     create_localclient_account(True)
Jul 03 22:42:23 homelab deluged[1013]:   File "/nix/store/bazg52ja240d6psfx19y0hdpr7rj3g07-python3.11-deluge-gtk-2.1.1/lib/python3.11/site>
Jul 03 22:42:23 homelab deluged[1013]:     with open(auth_file, 'a' if append else 'w', encoding='utf8') as _file:
Jul 03 22:42:23 homelab deluged[1013]: builtins.OSError: [Errno 30] Read-only file system: '/var/lib/deluge/.config/deluge/auth'
```
To fix it, I created a folder `/home/deluge` and set this in `configuration.nix`, `deluge.dataDir = "/home/deluge"`. After that everything worked. Let me know @liamwb if this helps you too.
