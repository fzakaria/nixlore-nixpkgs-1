From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quicktile: init at 0.4.0, nixos/quicktile: init module
Date: Sun, 29 Dec 2024 22:52:23 +0000
Message-ID: <355076.rc1899204499@nixpkgs.nixlore.dev>
In-Reply-To: <355076.patch.19f12ed1938c@nixpkgs.nixlore.dev>
References: <355076@nixpkgs.nixlore.dev> <355076.patch.19f12ed1938c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355076#discussion_r1899204499
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/quicktile.nix b/nixos/modules/services/x11/quicktile.nix
> @@ -0,0 +1,95 @@
> [...]
> +      partOf = [ "graphical-session.target" ];
> +
> +      preStart = ''
> +        install -Dm644 ${configFile} ''${XDG_CONFIG_HOME:-$HOME/.config}/quicktile.cfg
> +      '';
> +
> +      script = ''
> +        ${lib.getExe pkgs.quicktile} --daemonize &

```suggestion
        ${lib.getExe pkgs.quicktile} --daemonize
```
Type is already set to `forking`. If `--daemonize` does not fork, it should be set to `simple`.
