From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smatch: fix scan of standard headers, collect system headers
Date: Thu, 22 Aug 2024 18:06:05 +0000
Message-ID: <327513.rc1727599600@nixpkgs.nixlore.dev>
In-Reply-To: <327513.rc1726715633@nixpkgs.nixlore.dev>
References: <327513@nixpkgs.nixlore.dev> <327513.rc1726715633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327513#discussion_r1727599600
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/smatch/default.nix b/pkgs/development/tools/analysis/smatch/default.nix
> @@ -21,6 +23,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  patches = [
> +    (let
> +      clang-major = lib.versions.major (lib.getVersion llvmPackages.clang-unwrapped);
> +      clang-lib = lib.getLib llvmPackages.clang-unwrapped;
> +    in substituteAll {
> +      src = ./fix_include_path.patch;

It's a custom patch I wrote
