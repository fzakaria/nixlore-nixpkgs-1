From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.sqlite3: fix older builds with new LLVM
Date: Fri, 01 Dec 2023 03:30:15 +0000
Message-ID: <271309.rc1411561476@nixpkgs.nixlore.dev>
In-Reply-To: <271309.patch.12dd8c6e99b2@nixpkgs.nixlore.dev>
References: <271309@nixpkgs.nixlore.dev> <271309.patch.12dd8c6e99b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271309#discussion_r1411561476
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -804,6 +804,15 @@ in
>        "--with-sqlite3-include=${sqlite.dev}/include"
>        "--with-sqlite3-lib=${sqlite.out}/lib"
>      ];
> +  } // lib.optionalAttrs stdenv.cc.cc.isClang {
> +    patches = [

Patches are preferred to be applied unconditionally so that it is easier to detect when they break. Also `stdenv.cc.isClang` should be fine
