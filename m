From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vzic: init at 0-unstable-2024-06-04
Date: Wed, 27 Mar 2024 04:34:27 +0000
Message-ID: <299093.rc1540447950@nixpkgs.nixlore.dev>
In-Reply-To: <299093.patch.b937d377424e@nixpkgs.nixlore.dev>
References: <299093@nixpkgs.nixlore.dev> <299093.patch.b937d377424e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299093#discussion_r1540447950
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vz/vzic/package.nix b/pkgs/by-name/vz/vzic/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    glib
> +    libical
> +  ];
> +  postPatch = ''
> +    sed -ie "s|^OLSON_DIR.*|OLSON_DIR = ${version}|" ./Makefile
> +    sed -ie "s|^PRODUCT_ID.*|PRODUCT_ID = -//NixOS//NONSGML Citadel calendar//EN|" ./Makefile
> +    sed -ie "s|^TZID_PREFIX.*|TZID_PREFIX = /NixOS/Olson_%D_1/|" ./Makefile
> +  '';

The Makefile in `vzic` uses [conditional assignment](https://www.gnu.org/software/make/manual/html_node/Conditional-Assignment.html). This means that they can simply be overridden by environment, avoiding patching the Makefile.

```suggestion
  OLSON_DIR = version;
  PRODUCT_ID = "-//NixOS//NONSGML Citadel calendar//EN";
  TZID_PREFIX = "/NixOS/Olson_%D_1/";
```
