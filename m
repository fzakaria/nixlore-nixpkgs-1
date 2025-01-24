From: "tianmaitianmai" <tianmaitianmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could not start systemd-vconsole-setup.service during boot
Date: Fri, 24 Jan 2025 09:07:04 +0000
Message-ID: <312452.c2612016529@nixpkgs.nixlore.dev>
In-Reply-To: <312452@nixpkgs.nixlore.dev>
References: <312452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312452#issuecomment-2612016529
X-GitHub-Login: tianmaitianmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed the same issue today and I found I already had it from Sep 2024
> 
> ```
> Sep 12 09:31:14 nixos systemd-vconsole-setup[780]: popen: /nix/store/jgl506qlgvv5jciscs0iji2fqn1xi8gc-gzip-1.13/bin/gzip -d -c /etc/kbd/keymaps/i386/qwerty/us.map.gz: No such file or directory
> ```
> 
> In my case, after boot, there is `/etc/kbd/keymaps/i386/qwerty/us.map.gz`. So I add the following to my settings to delay the service
> 
>   systemd.services.systemd-vconsole-setup = {
>     unitConfig = {
>       After = "local-fs.target";
>     };
>   };
> 
> Then rebuild and reboot. The error does not occur during boot and `systemctl status systemd-vconsole-setup.service` gives the following.
> 
> ```
> Jan 24 15:41:46 nixos systemd[1]: Starting Virtual Console Setup...
> Jan 24 15:41:46 nixos systemd[1]: Finished Virtual Console Setup.
> ```
> 
> I am not sure if this is a right way but I hope this would be helpful.
> 
> Some info of my system when I tried the solution:
> 
> ```
>  - system: x86_64-linux
>  - host os: Linux 6.13.0, NixOS, 25.05 (Warbler)
>  - systemd: 257.2
> ```

⚠️ **WARN**:
I find two possible related options `console.earlySetup` and `boot.initrd.systemd.enable` from https://github.com/NixOS/nixpkgs/issues/257904#issuecomment-2024304441. If both of them are set as `true` and `systemd.services.systemd-vconsole-setup.unitConfig.After="local-fs.target";` is set, after reboot, `journalctl -b0 | grep vconsole` will give things like
```
Jan 24 16:47:14 nixos systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
Jan 24 16:47:15 nixos systemd[1]: sysroot-run-credentials-systemd\x2dvconsole\x2dsetup.service.mount: Deactivated successfully.
Jan 24 16:47:15 nixos systemd[1]: systemd-vconsole-setup.service: Deactivated successfully.
```
I am not sure if it is normal so I explicitly set both of `console.earlySetup` and `boot.initrd.systemd.enable` as `false` since that's the default.

⚠️ Again, I have **not** fully investigated the issue and related settings, thus I cannot ensure the solution won't cause any further issue. But I hope it to be helpful.
