From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: Switch to fetching source git instead of source tarball
Date: Mon, 15 Apr 2024 02:44:52 +0000
Message-ID: <304116.rc1565126226@nixpkgs.nixlore.dev>
In-Reply-To: <304116.patch.162275504b96@nixpkgs.nixlore.dev>
References: <304116@nixpkgs.nixlore.dev> <304116.patch.162275504b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304116#discussion_r1565126226
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -101,11 +101,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      patch -p3 -d $out < ${./draco-addon.patch}
> +    '';
> +  };
> +
> +  prePatch = ''
> +    mkdir scripts/addons
> +    cp -Rv ${finalAttrs.blender-addons}/* scripts/addons
> +  '';

Consider `srcs` instead of a src that is effectively outside of `srcs`.
