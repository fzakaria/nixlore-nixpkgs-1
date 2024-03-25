From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coq-modules: avoid top-level `with ...;` expressions
Date: Mon, 25 Mar 2024 21:05:39 +0000
Message-ID: <299010.rc1538239642@nixpkgs.nixlore.dev>
In-Reply-To: <299010.rc1538229766@nixpkgs.nixlore.dev>
References: <299010@nixpkgs.nixlore.dev> <299010.rc1538229766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299010#discussion_r1538239642
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/metacoq/default.nix b/pkgs/development/coq-modules/metacoq/default.nix
> @@ -1,11 +1,28 @@
>  { lib, fetchzip,
>    mkCoqDerivation, recurseIntoAttrs,  single ? false,
>    coqPackages, coq, equations, version ? null }@args:
> -with builtins // lib;

# 😬 
Hey, some folks believe in merging attrsets, and this is _definitely_ one way to do it.
