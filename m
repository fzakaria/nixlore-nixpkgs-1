From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: Add native build using graalvm
Date: Mon, 05 May 2025 10:44:14 +0000
Message-ID: <404324.rc2073221084@nixpkgs.nixlore.dev>
In-Reply-To: <404324.patch.7ff32209c5c0@nixpkgs.nixlore.dev>
References: <404324@nixpkgs.nixlore.dev> <404324.patch.7ff32209c5c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404324#discussion_r2073221084
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
> @@ -34,16 +48,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    patches = [
>      (replaceVars ./fix_kotlin_classpath.patch { gradle = gradle.unwrapped; })
> +    ./use_nix_graalvm_instead_of_download.patch
>      ./disable_gradle_codegen_tests.patch
>      ./disable_bad_tests.patch
>    ];
>  
> +  postPatch = ''

```suggestion
  postPatch = lib.optionalString nativeBuild ''
```
