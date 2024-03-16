From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.moltenvk: clean up derivation
Date: Sat, 16 Mar 2024 15:13:40 +0000
Message-ID: <295856.rc1527187216@nixpkgs.nixlore.dev>
In-Reply-To: <295856.patch.bf86b51cd2a9@nixpkgs.nixlore.dev>
References: <295856@nixpkgs.nixlore.dev> <295856.patch.bf86b51cd2a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295856#discussion_r1527187216
X-GitHub-Login: ghost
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

this clang++ seems more apt for the postBuild hook. write it into Products/Release/libMoltenVK.dylib next to the.a

the installPhase and the buildPhase both need the runHook preBuild/postBuild.
