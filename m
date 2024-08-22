From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smatch: fix scan of standard headers, collect system headers
Date: Thu, 22 Aug 2024 09:38:44 +0000
Message-ID: <327513.rc1726715633@nixpkgs.nixlore.dev>
In-Reply-To: <327513@nixpkgs.nixlore.dev>
References: <327513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327513#discussion_r1726715633
X-GitHub-Login: SuperSandro2000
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

Is this a custom patch by us or sourced from somewhere?
