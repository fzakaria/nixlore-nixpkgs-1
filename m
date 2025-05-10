From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-api-proxy: 1.0.16 -> 1.0.20
Date: Sat, 10 May 2025 15:59:20 +0000
Message-ID: <405166.c2868989731@nixpkgs.nixlore.dev>
In-Reply-To: <405166@nixpkgs.nixlore.dev>
References: <405166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405166#issuecomment-2868989731
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The generated units looks fine:
> 
> ```
> $ cat /nix/store/mk3j0lllx00xck94ywib5jnqswjsj3k8-dde-api-proxy-1.0.20/lib/systemd/system/dde-api-dbus-proxy-v1.service
> [Unit]
> Description=dde-api-proxy-v1 service
> 
> [Service]
> Type=dbus
> BusName=com.deepin.daemon.Accounts
> ExecStart=/nix/store/mk3j0lllx00xck94ywib5jnqswjsj3k8-dde-api-proxy-1.0.20/lib/dde-api-proxy/dbus-proxy/dde-api-dbus-proxy-v1 --system
> 
> DevicePolicy=closed
> 
> ProtectSystem=full
> ProtectHome=yes
> PrivateTmp=yes
> PrivateDevices=yes
> PrivateNetwork=yes
> ProtectHostname=yes
> ProtectClock=yes
> ProtectKernelTunables=yes
> ProtectKernelModules=yes
> ProtectKernelLogs=yes
> ProtectControlGroups=yes
> RestrictAddressFamilies=AF_UNIX
> RestrictNamespaces=yes
> LockPersonality=yes
> RestrictRealtime=yes
> RestrictSUIDSGID=yes
> RemoveIPC=yes
> 
> $ cat /nix/store/mk3j0lllx00xck94ywib5jnqswjsj3k8-dde-api-proxy-1.0.20/lib/systemd/user/dde-api-dbus-proxy-v1.service 
> [Unit]
> Description=dde-api-proxy-v1 service
> 
> Requires=dbus.socket
> After=dbus.socket
> 
> [Service]
> Type=dbus
> BusName=com.deepin.api.XEventMonitor
> ExecStart=/nix/store/mk3j0lllx00xck94ywib5jnqswjsj3k8-dde-api-proxy-1.0.20/lib/dde-api-proxy/dbus-proxy/dde-api-dbus-proxy-v1
> Slice=session.slice
> ```

Oh, my bad.


deepin has compatibility issues with qt 6.9, and the dock tray cannot be rendered. I can't solve it, and I plan to remove the deepin installation option from Calamares. At least now it is not recommended to use deepin in nixos
