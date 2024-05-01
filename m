From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Wed, 01 May 2024 06:41:35 +0000
Message-ID: <307833.rc1585941535@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1585941535
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -362,7 +363,7 @@ stdenv.mkDerivation (finalAttrs: {
>          for engine in BLENDER_EEVEE CYCLES; do
>            echo "Rendering with $engine..."
>            # Beware that argument order matters
> -          ${finalAttrs.finalPackage}/${BLENDER_EXE} \
> +          ${finalAttrs.finalPackage}/bin/blender \

❓ Could `lib.getExe` be used here and would that be beneficial?

```suggestion
          ${lib.getExe blender} \
```
