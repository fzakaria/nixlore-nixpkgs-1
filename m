From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.sqlite3: fix older builds with new LLVM
Date: Fri, 01 Dec 2023 04:00:33 +0000
Message-ID: <271309.rc1411574209@nixpkgs.nixlore.dev>
In-Reply-To: <271309.rc1411561476@nixpkgs.nixlore.dev>
References: <271309@nixpkgs.nixlore.dev> <271309.rc1411561476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271309#discussion_r1411574209
X-GitHub-Login: viraptor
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

So here it's done on purpose to be a bit more defensive. We've got 6 cases:

| Gem version | GCC  | LLVM |
| --- | --- | --- |
| New | ✅ Works | ✅ Fixed upstream  |
| Old | ✅ Works | ⚠️ Needs patch |
| Very old | ❓ Maybe works | ❓ |

Since the patch targets the moment between New and Old, it may not apply on the "Very old" version. But that version may be just fine with GCC. I'm not really up for checking all old versions of the sqlite gem to check the real thresholds, but I thought I'll at least leave GCC with a chance to do the right thing.

TL;DR - I don't want to break old versions which may still be ok.
