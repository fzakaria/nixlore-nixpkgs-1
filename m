From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freshBootstrapTools: Overlay the package set with the desired LLVM
Date: Mon, 13 Nov 2023 04:42:36 +0000
Message-ID: <267058.rc1390620173@nixpkgs.nixlore.dev>
In-Reply-To: <267058.patch.985ff1cb889d@nixpkgs.nixlore.dev>
References: <267058@nixpkgs.nixlore.dev> <267058.patch.985ff1cb889d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267058#discussion_r1390620173
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -1,5 +1,8 @@
>  { pkgspath ? ../../.., test-pkgspath ? pkgspath
>  , localSystem ? { system = builtins.currentSystem; }
> +# Specify the desired LLVM version in an overlay to avoid the use of
> +# mismatching versions.

Could you clarify here what is mismatched with what?

As I understand it, prior to this PR, there was only one version of `llvmPackages` visible in this derivation.  It might not have been `llvmPackages_11`, but at least there was only one version.

What is the source of the "11" constraint?
