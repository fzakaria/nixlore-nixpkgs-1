From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-tasks: init at 0-unstable-2024-04-30
Date: Sun, 21 Apr 2024 21:50:13 +0000
Message-ID: <305008.rc1573928846@nixpkgs.nixlore.dev>
In-Reply-To: <305008.rc1571002180@nixpkgs.nixlore.dev>
References: <305008@nixpkgs.nixlore.dev> <305008.rc1571002180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305008#discussion_r1573928846
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-tasks/package.nix b/pkgs/by-name/co/cosmic-tasks/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    darwin.apple_sdk.frameworks.Metal
> +    darwin.apple_sdk.frameworks.QuartzCore
> +    darwin.apple_sdk.frameworks.Security
> +  ] ++ lib.optionals stdenv.isLinux [
> +    wayland
> +  ];
> +
> +  postFixup = ''

Actually, I copied this snippet from another cosmic application derivation.
It looks like most of them need to be patched this way:
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/co/cosmic-edit/package.nix#L84-L101
- https://github.com/NixOS/nixpkgs/blob/61153af0687961878831e00f2de200d9bc2d8224/pkgs/by-name/co/cosmic-files/package.nix#L64-L69
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/co/cosmic-launcher/package.nix#L59-L62
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/co/cosmic-notifications/package.nix#L61-L64
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/co/cosmic-store/package.nix#L75-L90
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/co/cosmic-term/package.nix#L95-L108
