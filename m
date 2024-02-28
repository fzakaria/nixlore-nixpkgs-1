From: "matusf" <matusf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kikit: 1.4.0 -> 1.5.0
Date: Wed, 28 Feb 2024 10:30:55 +0000
Message-ID: <291734.rc1505725704@nixpkgs.nixlore.dev>
In-Reply-To: <291734.rc1503682205@nixpkgs.nixlore.dev>
References: <291734@nixpkgs.nixlore.dev> <291734.rc1503682205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291734#discussion_r1505725704
X-GitHub-Login: matusf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
> @@ -55,6 +56,10 @@ buildPythonApplication rec {
>      versioneer
>      bc
>      zip
> +    # OpenSCAD is an optional dependency (see
> +    # https://github.com/yaqwsx/KiKit/blob/v1.5.0/docs/installation/intro.md#optional-dependencies),
> +    # but is needed to run unit tests.
> +    openscad

It is optional in a sense that if you have it, `kikit` can do more stuff. E.g. you will be able to export 3D models of stencil [as said in docs](https://github.com/yaqwsx/KiKit/blob/v1.5.0/docs/installation/intro.md#optional-dependencies).  This command will be available: `kikit stencil createprinted` (see https://github.com/NixOS/nixpkgs/pull/249464#issuecomment-1814663358). So shall we put it in `propagatedBuildInputs`?
