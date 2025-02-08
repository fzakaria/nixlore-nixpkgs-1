From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmp: Portability improvements
Date: Sat, 08 Feb 2025 10:08:56 +0000
Message-ID: <380299.rc1947556342@nixpkgs.nixlore.dev>
In-Reply-To: <380299.rc1947552204@nixpkgs.nixlore.dev>
References: <380299@nixpkgs.nixlore.dev> <380299.rc1947552204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380299#discussion_r1947556342
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
> @@ -53,6 +59,8 @@ stdenv.mkDerivation (rec {
>  
>    buildInputs = [
>      (if stdenv.buildPlatform == stdenv.hostPlatform then llvm else targetLlvm)
> +  ] ++ lib.optionals (ompdSupport && ompdGdbSupport) [

I feel like this makes it easier (if refactoring, for example) to lead to strange states where we're adding dependencies for features that were intended to be disabled.

The assert statement above does catch this, but I'd prefer not to rely on it.
