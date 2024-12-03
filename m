From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.patchNupkgs: fix patchelf usage
Date: Tue, 03 Dec 2024 20:21:00 +0000
Message-ID: <361450.rc1868316496@nixpkgs.nixlore.dev>
In-Reply-To: <361450.rc1868312773@nixpkgs.nixlore.dev>
References: <361450@nixpkgs.nixlore.dev> <361450.rc1868312773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361450#discussion_r1868316496
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/patch-nupkgs.nix b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
> @@ -31,34 +31,42 @@ writeShellScriptBin "patch-nupkgs" (
> [...]
> +            ${patchelf}/bin/patchelf \
> +              --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
> +              "$tmp" ||:
> +          fi
> +
>            # This makes sure that if the binary requires some specific runtime dependencies, it can find it.
>            # This fixes dotnet-built binaries like crossgen2
>            ${patchelf}/bin/patchelf \

It was before because even when there's no interpreter, `patchelf` still returns a zero exit code, which would've made it enter the `if` anyways.
