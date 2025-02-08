From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmp: Portability improvements
Date: Sat, 08 Feb 2025 09:39:27 +0000
Message-ID: <380299.rc1947552204@nixpkgs.nixlore.dev>
In-Reply-To: <380299.patch.d882cebdd695@nixpkgs.nixlore.dev>
References: <380299@nixpkgs.nixlore.dev> <380299.patch.d882cebdd695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380299#discussion_r1947552204
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
> @@ -53,6 +59,8 @@ stdenv.mkDerivation (rec {
>  
>    buildInputs = [
>      (if stdenv.buildPlatform == stdenv.hostPlatform then llvm else targetLlvm)
> +  ] ++ lib.optionals (ompdSupport && ompdGdbSupport) [

```suggestion
  ] ++ lib.optionals ompdGdbSupport [
```

It's the gdb support specifically that needs Python, right? (I know it's the same thing but it's clearer to only check the specific thing.)
