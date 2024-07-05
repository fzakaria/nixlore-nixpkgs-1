From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjph: init at 0.14.2
Date: Fri, 05 Jul 2024 03:25:04 +0000
Message-ID: <324125.rc1666192179@nixpkgs.nixlore.dev>
In-Reply-To: <324125.patch.fedc0b231a6b@nixpkgs.nixlore.dev>
References: <324125@nixpkgs.nixlore.dev> <324125.patch.fedc0b231a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324125#discussion_r1666192179
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openjph/package.nix b/pkgs/by-name/op/openjph/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  outputs = [ "out" "dev" ];
> +
> +  cmakeFlags = [
> +    "-DOJPH_ENABLE_TIFF_SUPPORT=OFF"
> +  ];
> +
> +  strictDeps = true;
> +

```suggestion

  passthru = {
    tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
    updateScript = nix-update-script { };
  };

```
this should help with maintenance
