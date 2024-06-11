From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune3d: Fix darwin build
Date: Tue, 11 Jun 2024 12:08:56 +0000
Message-ID: <319014.rc1634748260@nixpkgs.nixlore.dev>
In-Reply-To: <319014.patch.893a4feeb574@nixpkgs.nixlore.dev>
References: <319014@nixpkgs.nixlore.dev> <319014.patch.893a4feeb574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319014#discussion_r1634748260
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dune3d/package.nix b/pkgs/by-name/du/dune3d/package.nix
> @@ -10,33 +11,48 @@
> [...]
>    };
>  
> +  postPatch = lib.optionalString stdenv.isDarwin ''
> +    # uuid.h is bundled with system frameworks on darwin
> +    substituteInPlace meson.build \
> +      --replace-fail "uuid = dependency('uuid')" "" \
> +      --replace-fail "build_dependencies += uuid" ""
> +  '';

Replace the build input `linuuid` with `libossp_uuid` for Darwin.
