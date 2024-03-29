From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin: setup hook to fix dylib references
Date: Fri, 29 Mar 2024 19:56:10 +0000
Message-ID: <299088.rc1544821440@nixpkgs.nixlore.dev>
In-Reply-To: <299088.rc1539562282@nixpkgs.nixlore.dev>
References: <299088@nixpkgs.nixlore.dev> <299088.rc1539562282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299088#discussion_r1544821440
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcs50/default.nix b/pkgs/development/libraries/libcs50/default.nix
> @@ -11,6 +11,8 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-A4CEU5wfwykVTDIsKZnQ8co+6RwBGYGZEZxRFzQTKBI=";
>    };
>  
> +  nativeBuildInputs = lib.optionals stdenv.isDarwin [ fixDarwinDylibNames ];

There’s an old issue for it: https://github.com/NixOS/nixpkgs/issues/21624. In practice, less than 1% of packages in nixpkgs need it (going by grepping for the number of references in nixpkgs). I don’t think it should be added if it’s not used very much (and if it were, it should be done as an `extraNativeBuildInput`, so it can be dropped when cross-compiling).
