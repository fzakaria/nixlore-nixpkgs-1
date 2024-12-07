From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: fix shellcheck availability check
Date: Sat, 07 Dec 2024 19:19:34 +0000
Message-ID: <362868.rc1874550765@nixpkgs.nixlore.dev>
In-Reply-To: <362868.patch.83e3724538d1@nixpkgs.nixlore.dev>
References: <362868@nixpkgs.nixlore.dev> <362868.patch.83e3724538d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362868#discussion_r1874550765
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -299,7 +299,7 @@ rec {
>          # GHC (=> shellcheck) isn't supported on some platforms (such as risc-v)
>          # but we still want to use writeShellApplication on those platforms
>          let
> -          shellcheckSupported = lib.meta.availableOn stdenv.buildPlatform shellcheck-minimal.compiler;
> +          shellcheckSupported = (builtins.tryEval shellcheck-minimal.outPath).success;

I think we should keep the availableOn check since it is the intended way and what we're doing is kind of hacky because whether something fails to evaluate can also be influenced by `broken` etc. which is configurable.

Also all checks should be performed on the compiler.

```suggestion
          shellcheckSupported = lib.meta.availableOn stdenv.buildPlatform shellcheck-minimal.compiler && (builtins.tryEval shellcheck-minimal.compiler.outPath).success;
```
