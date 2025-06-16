From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Mon, 16 Jun 2025 00:16:14 +0000
Message-ID: <417048.rc2148873864@nixpkgs.nixlore.dev>
In-Reply-To: <417048@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#discussion_r2148873864
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12939,6 +12939,16 @@ with pkgs;
> [...]
> +    let
> +      joplin-desktop-source = callPackage ../by-name/jo/joplin-desktop/package.nix { };
> +      package = if lib.meta.availableOn stdenv.hostPlatform joplin-desktop-source
> +        then joplin-desktop-source
> +        else joplin-desktop-bin;
> +    in
> +      package;
> +

As the CI suggests you need to _either_ have the package in pkgs/by-name _or_ declare it in `all-packages.nix`. In this case, I believe you could move `pkgs/by-name/jo/joplin-desktop` to `pkgs/by-name/jo/joplin-desktop-source`.
