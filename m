From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obj-magic: init at unstable-2020-09-20
Date: Sat, 27 Apr 2024 16:38:12 +0000
Message-ID: <306627.rc1581856332@nixpkgs.nixlore.dev>
In-Reply-To: <306627.patch.8811a8fafc24@nixpkgs.nixlore.dev>
References: <306627@nixpkgs.nixlore.dev> <306627.patch.8811a8fafc24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306627#discussion_r1581856332
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obj-magic/package.nix b/pkgs/by-name/ob/obj-magic/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -D obj-magic $out/bin/obj-magic
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "obj-magic is a command line tool for manipulating Wavefront OBJ 3d meshes";

You should remove the package name from the beginning and change `3d` to `3D`

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
 * `meta.description` must:
   * Be capitalized.
   * Not start with the package name.
     * More generally, it should not refer to the package name.
