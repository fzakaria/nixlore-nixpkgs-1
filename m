From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.compiler-rt: refactor
Date: Sun, 30 Mar 2025 09:16:01 +0000
Message-ID: <394539.rc2020105853@nixpkgs.nixlore.dev>
In-Reply-To: <394539.patch.e6342f8e8ac7@nixpkgs.nixlore.dev>
References: <394539@nixpkgs.nixlore.dev> <394539.patch.e6342f8e8ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394539#discussion_r2020105853
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -100,10 +100,9 @@ stdenv.mkDerivation (finalAttrs: {
>            # Prevent a compilation error on darwin
>            (getVersionFile "compiler-rt/darwin-targetconditionals.patch")
>        # TODO: make unconditional and remove in <15 section below. Causes rebuilds.
> -      ++ lib.optionals (lib.versionAtLeast release_version "15") [
> +      ++ lib.optional (lib.versionAtLeast release_version "15")

Weak oppose changing to lib.optional. Lots of people do refactors going the opposite way — to never using lib.optional, because it's easy to accidentally pass a list to it, which will be silently removed if in e.g. buildInputs, and because the distinction is apparently confusing to newcomers.
