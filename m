From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 13 Oct 2024 15:49:57 +0000
Message-ID: <348193.rc1798421404@nixpkgs.nixlore.dev>
In-Reply-To: <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1798421404
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -0,0 +1,73 @@
> [...]
> +          configPackages = [ cfg.package ];
> +          extraPortals = [ cfg.portalPackage ];
> +        };
> +      }
> +
> +      (import ./wayland-session.nix {
> +        inherit lib pkgs;
> +        enableWlrPortal = false;

Niri doesn't support Xwayland, and doesn't depend on it. Don't enable it by default; it's not gonna be seamless anyway.

A user who wants to enable Xwayland for rootless usage can do so manually.

```suggestion
        enableWlrPortal = false;
        enableXwayland = false;
```

We could provide some option to automatically enable `xwayland-satellite`, and actually make this seamless. In that case, i still think `enableXwayland = false;` makes sense as a default value, because `xwayland-satellite` shouldn't require `Xwayland` to be globally installed. (it's effectively an alternative `Xwayland` package; almost)
