From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smatch: fix scan of standard headers, collect system headers
Date: Tue, 16 Jul 2024 13:54:46 +0000
Message-ID: <327513.rc1679448937@nixpkgs.nixlore.dev>
In-Reply-To: <327513.rc1679441171@nixpkgs.nixlore.dev>
References: <327513@nixpkgs.nixlore.dev> <327513.rc1679441171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327513#discussion_r1679448937
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/smatch/default.nix b/pkgs/development/tools/analysis/smatch/default.nix
> @@ -8,19 +8,36 @@
> [...]
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-Pv3bd2cjnQKnhH7TrkYWfDEeaq6u/q/iK1ZErzn6bME=";
>    };
>  
> +  patches = [
> +    (let
> +      clang-major = lib.versions.major (lib.getVersion llvmPackages.clang-unwrappedclang);
> +      clang-lib = lib.getLib llvmPackages.clang-unwrappedclang;

Bad copy-paste in last minute refactoring, my bad.

Works with `llvmPackages.clang-unwrapped` but not `llvmPackages.clang`
