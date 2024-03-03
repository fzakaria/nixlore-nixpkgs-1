From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.asciicast: fix build
Date: Sun, 03 Mar 2024 21:44:45 +0000
Message-ID: <291604.rc1510406080@nixpkgs.nixlore.dev>
In-Reply-To: <291604.patch.a6b2ea4147cd@nixpkgs.nixlore.dev>
References: <291604@nixpkgs.nixlore.dev> <291604.patch.a6b2ea4147cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291604#discussion_r1510406080
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -309,6 +309,7 @@ let
>    };
>  
>    packagesWithNativeBuildInputs = {
> +    asciicast = [ pkgs.lzma.dev pkgs.bzip2.dev pkgs.zlib.dev pkgs.icu.dev ];

We should be more careful with these dependencies: all of these are not native build inputs but build inputs. The distinction is a bit moot with R but let's try to start cleaning these up.
