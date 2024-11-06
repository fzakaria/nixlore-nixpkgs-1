From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: init
Date: Wed, 06 Nov 2024 23:49:18 +0000
Message-ID: <354029.rc1831864708@nixpkgs.nixlore.dev>
In-Reply-To: <354029.rc1831814663@nixpkgs.nixlore.dev>
References: <354029@nixpkgs.nixlore.dev> <354029.rc1831814663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354029#discussion_r1831864708
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  src = fs.toSource {
> +    root = ./.;
> +    fileset = fs.unions [
> +      ./nixos_rebuild
> +      ./pyproject.toml
> +      ./tests
> +    ];
> +  };

We do avoid `src = ./.;` in general because it means even e.g. Nix formatting changes rebuild packages. A separate source directory would be best here.
