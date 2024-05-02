From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Thu, 02 May 2024 07:02:44 +0000
Message-ID: <307833.rc1587159401@nixpkgs.nixlore.dev>
In-Reply-To: <307833.rc1585941535@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.rc1585941535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1587159401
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

If the package's `mainProgram` would change, then `${lib.getExe finalAttrs.finalPackage}` would be more "future-proof", but I can see that `mainProgram` will hardly change, if ever, especially for `blender`.

Using `${lib.getExe finalAttrs.finalPackage}` might have a slight added benefit for other (new) packages if future contributors look at the blender nix package for inspiration / "best practices". 🙂
