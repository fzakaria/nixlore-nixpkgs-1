From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add i3ipc-gjs
Date: Sat, 23 Mar 2024 21:15:23 +0000
Message-ID: <298106.rc1536693401@nixpkgs.nixlore.dev>
In-Reply-To: <298106.patch.10cc1b95f0c0@nixpkgs.nixlore.dev>
References: <298106@nixpkgs.nixlore.dev> <298106.patch.10cc1b95f0c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298106#discussion_r1536693401
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i3/i3ipc-gjs/package.nix b/pkgs/by-name/i3/i3ipc-gjs/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    repo = "i3ipc-gjs";
> +    rev = "v${version}";
> +    sha256 = "sha256-x5XMS3md3V2ytBgtQ6pXRynNF6PqL+GjQwPJYUl54UY=";
> +  };
> +
> +  buildPhase = ''
> +    ./autogen.sh --with-gjs-overrides-dir=$out/usr/share/gjs-1.0/overrides
> +  '';

```suggestion
  configureFlags = [
    (lib.withFeatureAs true "gjs-overrides-dir" "$(out)/share/gjs-1.0/overrides")
  ];
```
