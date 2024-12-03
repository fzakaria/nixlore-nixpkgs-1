From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.patchNupkgs: fix patchelf usage
Date: Tue, 03 Dec 2024 20:18:37 +0000
Message-ID: <361450.rc1868312773@nixpkgs.nixlore.dev>
In-Reply-To: <361450.patch.a00e463c988f@nixpkgs.nixlore.dev>
References: <361450@nixpkgs.nixlore.dev> <361450.patch.a00e463c988f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361450#discussion_r1868312773
X-GitHub-Login: corngood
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

I believe this part will now be reached for shared libs, where it wasn't before (no interpreter).  Is that okay?
