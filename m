From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Sun, 30 Mar 2025 13:52:37 +0000
Message-ID: <392837.rc2020163942@nixpkgs.nixlore.dev>
In-Reply-To: <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2020163942
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,169 @@
> [...]
> +        xwayland
> +      ]
> +      ++ lib.optionals config.services.flatpak.enable [
> +        cosmic-store
> +      ]
> +    ) config.environment.cosmic.excludePackages;
> +
> +    # NixOS has distro-wide defaults for Wayland compositors

```suggestion
    # Distro-wide defaults for graphical sessions
```

This does not only apply to Wayland compositors. For example, phosh too uses it.

https://github.com/NixOS/nixpkgs/blob/567f1e2d2a89ede51145ef7c2af25bda3bd0147c/nixos/modules/services/x11/desktop-managers/phosh.nix#L215
