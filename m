From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.patchNupkgs: fix patchelf usage
Date: Tue, 03 Dec 2024 20:14:07 +0000
Message-ID: <361450.rc1868307810@nixpkgs.nixlore.dev>
In-Reply-To: <361450.patch.a00e463c988f@nixpkgs.nixlore.dev>
References: <361450@nixpkgs.nixlore.dev> <361450.patch.a00e463c988f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361450#discussion_r1868307810
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/patch-nupkgs.nix b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
> @@ -31,34 +31,38 @@ writeShellScriptBin "patch-nupkgs" (
> [...]
> -        exec {fd}<&-
> -        if [ "$magic" = $'\177ELF' ]; then return 0; else return 1; fi
> -    }
>      cd "$1"
>    ''
>    + lib.optionalString stdenv.hostPlatform.isLinux ''
> +    isNonStaticExecutableELF() {
> +      if magic=$(od --address-radix=n --read-bytes=4 --format=c "$1") \

the vars here should probably be local
