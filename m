From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: enable ROCm support
Date: Sun, 17 Mar 2024 00:42:03 +0000
Message-ID: <296468.rc1527383908@nixpkgs.nixlore.dev>
In-Reply-To: <296468.patch.f1c23416e376@nixpkgs.nixlore.dev>
References: <296468@nixpkgs.nixlore.dev> <296468.patch.f1c23416e376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296468#discussion_r1527383908
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/btop/default.nix b/pkgs/tools/system/btop/default.nix
> @@ -24,17 +27,24 @@ stdenv.mkDerivation rec {
> [...]
> +
>    installFlags = [ "PREFIX=$(out)" ];
>  
>    postInstall = ''
>      ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc.cc} $(readlink -f $out/bin/btop)
> +  '' +
> +  lib.optionalString (runtimeLibs != [ ]) ''
> +    wrapProgram $(readlink -f $out/bin/btop) --prefix LD_LIBRARY_PATH ':' ${lib.makeLibraryPath runtimeLibs}

Isn't `btop` an elf binary? Then you can just `patchelf --add-rpath` instead. You'd have to do that in `postPhases`.

P.S. Generally it's best not to rely on `rec` in `mkDerivation rec { ... }` because it doesn't play nice with the overrides. You can use `mkDerivation (finalAttrs: { ... })` or you can lower the logic to the level of bash (`$runtimeLibs` at build time are consistent with the overrides)
