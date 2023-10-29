From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Sun, 29 Oct 2023 20:00:25 +0000
Message-ID: <264126.rc1375503388@nixpkgs.nixlore.dev>
In-Reply-To: <264126.rc1375398399@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev> <264126.rc1375398399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#discussion_r1375503388
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/m4rie/default.nix b/pkgs/development/libraries/science/math/m4rie/default.nix
> @@ -21,6 +21,7 @@ stdenv.mkDerivation rec {
>      m4ri
>    ];
>  
> +  makeFlags = [] ++ lib.optionals stdenv.isDarwin [ "CFLAGS=-O0" ];

Gotcha. Could you please try to build m4rie using `clangStdenv` to see if this codegen issue affects Linux too? This one-liner should do the trick: `nix-build -E "with import <nixpkgs> {}; pkgs.m4rie.override{ stdenv = pkgs.clangStdenv; }"`
