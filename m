From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.moltenvk: clean up derivation
Date: Sun, 17 Mar 2024 01:39:03 +0000
Message-ID: <295856.rc1527394797@nixpkgs.nixlore.dev>
In-Reply-To: <295856.rc1527187216@nixpkgs.nixlore.dev>
References: <295856@nixpkgs.nixlore.dev> <295856.rc1527187216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295856#discussion_r1527394797
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/moltenvk/default.nix b/pkgs/os-specific/darwin/moltenvk/default.nix
> @@ -49,106 +59,113 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        -framework Metal \
> +        -framework QuartzCore \
> +        -lobjc \
> +        -lMoltenVKShaderConverter \
> +        -lspirv-cross-reflect \
> +        -install_name "$out/lib/libMoltenVK.dylib" \
> +        -o "$out/lib/libMoltenVK.dylib" \
> +        -force_load Products/Release/libMoltenVK.a

This should be done. I tried to follow where upstream puts the dylib in the `Package` hierarchy. I didn’t create a fake xcframework for the static library though.
