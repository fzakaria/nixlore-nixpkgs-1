From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lact: init
Date: Thu, 29 May 2025 14:12:30 +0000
Message-ID: <411707.rc2114065482@nixpkgs.nixlore.dev>
In-Reply-To: <411707.rc2114057365@nixpkgs.nixlore.dev>
References: <411707@nixpkgs.nixlore.dev> <411707.rc2114057365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411707#discussion_r2114065482
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lact.nix b/nixos/modules/services/hardware/lact.nix
> @@ -0,0 +1,39 @@
> [...]
> +    package = lib.mkPackageOption pkgs "lact" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +    systemd.packages = [ cfg.package ];
> +
> +    systemd.services.lactd = {

Yep. https://github.com/ilya-zlobintsev/LACT/blob/5b3ccff915cef5d9de214ccec21937d808124ae2/res/lactd.service

The end result is this:

```
❯  cat /etc/systemd/system/lactd.service   
[Unit]
Description=GPU Control Daemon
After=multi-user.target

[Service]
ExecStart=/nix/store/iqwjjy5f3k509f9g7fsjf412vbjkj80p-lact-0.7.4/bin/lact daemon
Nice=-10
Restart=on-failure

[Install]
WantedBy=multi-user.target
```
