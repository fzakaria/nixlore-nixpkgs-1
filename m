From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.camelot: fix missing ghostscript library; 0.11.0 -> 1.0.0
Date: Mon, 01 Sep 2025 11:35:21 +0000
Message-ID: <391671.rc2313710126@nixpkgs.nixlore.dev>
In-Reply-To: <391671.patch.eb40571b808a@nixpkgs.nixlore.dev>
References: <391671@nixpkgs.nixlore.dev> <391671.patch.eb40571b808a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391671#discussion_r2313710126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/camelot/default.nix b/pkgs/development/python-modules/camelot/default.nix
> @@ -1,44 +1,57 @@
> [...]
> +  patches = [ ./ghostscript.patch ];
> +
> +  postPatch = ''
> +    substituteInPlace camelot/backends/ghostscript_backend.py \
> +      --replace-fail '@ghostscript@' ${lib.getExe pkgs.ghostscript_headless}
> +  '';
> +
>    nativeBuildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
