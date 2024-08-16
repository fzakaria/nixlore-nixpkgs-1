From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: add wayland support
Date: Fri, 16 Aug 2024 16:38:49 +0000
Message-ID: <335099.rc1720073028@nixpkgs.nixlore.dev>
In-Reply-To: <335099.rc1719908304@nixpkgs.nixlore.dev>
References: <335099@nixpkgs.nixlore.dev> <335099.rc1719908304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335099#discussion_r1720073028
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godot_4/package.nix b/pkgs/by-name/go/godot_4/package.nix
> @@ -34,13 +36,13 @@
>    withTarget ? "editor",
>    withTouch ? true,
>    withUdev ? true,
> +  withWayland ? true,

If you want hydra to continuously build for Wayland you have to add an alias for that. Either in `pkgs/top-level/all-packages.nix` or `pkgs/by-name`. `all-packages.nix` is likely more appropriate since it is just an override.
X11 users should not have to download Wayland.
X11 has always been the default option.
