From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: throw when using mold for targeting darwin
Date: Mon, 02 Sep 2024 18:39:02 +0000
Message-ID: <338984.rc1741194949@nixpkgs.nixlore.dev>
In-Reply-To: <338984.rc1741154198@nixpkgs.nixlore.dev>
References: <338984@nixpkgs.nixlore.dev> <338984.rc1741154198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338984#discussion_r1741194949
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -261,25 +261,27 @@ rec {
> [...]
> +      # gcc >12.1.0 supports '-fuse-ld=mold'
> +      # the wrap ld above in bintools supports gcc <12.1.0 and shouldn't harm >12.1.0
> +      # https://github.com/rui314/mold#how-to-use
> +      } // lib.optionalAttrs (stdenv.cc.isClang || (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "12")) {
> +        mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
> +          NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "") + " -fuse-ld=mold";
> +        });
> +      });

> I buy that, but this PR's content over most of these lines IS a formatting change -- so making it be the nixfmt version, not a hand rolled version, makes sense to me.

It's only whitespace changes which `git blame` can ignore with `-w`
