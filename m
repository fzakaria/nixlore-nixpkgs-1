From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.sqlite3: fix older builds with new LLVM
Date: Fri, 01 Dec 2023 05:20:52 +0000
Message-ID: <271309.rc1411622040@nixpkgs.nixlore.dev>
In-Reply-To: <271309.rc1411561476@nixpkgs.nixlore.dev>
References: <271309@nixpkgs.nixlore.dev> <271309.rc1411561476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271309#discussion_r1411622040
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

I see. That makes sense to me.
