From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 4.3.2 -> 4.4.0
Date: Fri, 21 Mar 2025 13:53:36 +0000
Message-ID: <391594.rc2007626661@nixpkgs.nixlore.dev>
In-Reply-To: <391594.rc2006901097@nixpkgs.nixlore.dev>
References: <391594@nixpkgs.nixlore.dev> <391594.rc2006901097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391594#discussion_r2007626661
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -201,6 +172,7 @@ stdenv'.mkDerivation (finalAttrs: {
>        "-DWITH_OPENIMAGEDENOISE=${if openImageDenoiseSupport then "ON" else "OFF"}"
>        "-DWITH_OPENSUBDIV=ON"
>        "-DWITH_OPENVDB=ON"
> +      "-DWITH_PIPEWIRE=OFF"

Personally don’t really want to support something that upstream doesn’t support ([src](https://projects.blender.org/blender/blender/src/tag/v4.4.0/build_files/cmake/config/blender_release.cmake#L86-L87)). It’s an outstanding todo item, IMO, to more properly consume Blender’s own release config in our packaging so we make fewer deviations.
