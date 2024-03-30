From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcs50: fixDarwinDylibNames hook on darwin
Date: Sat, 30 Mar 2024 20:56:41 +0000
Message-ID: <300242.rc1545495694@nixpkgs.nixlore.dev>
In-Reply-To: <300242.rc1545491319@nixpkgs.nixlore.dev>
References: <300242@nixpkgs.nixlore.dev> <300242.rc1545491319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300242#discussion_r1545495694
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcs50/default.nix b/pkgs/development/libraries/libcs50/default.nix
> @@ -11,18 +11,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    cp -R build/lib $out/lib
> -    cp -R build/include $out/include
> +    make install DESTDIR="$out"
> +  '' + lib.optionalString stdenv.isLinux ''
>      ln -sf $out/lib/libcs50.so.11.0.2 $out/lib/libcs50.so.11
> +  '' + ''
>      runHook postInstall
>    '';

sorry I'm just playing around with some stuff, using this as a sandbox. Let me revert to draft.
