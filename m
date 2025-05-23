From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] g-golf: init at 0.8.5
Date: Fri, 23 May 2025 19:06:18 +0000
Message-ID: <410234.rc2105260889@nixpkgs.nixlore.dev>
In-Reply-To: <410234.r2865426628@nixpkgs.nixlore.dev>
References: <410234@nixpkgs.nixlore.dev> <410234.r2865426628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410234#discussion_r2105260889
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/g-/g-golf-adw-1-examples/package.nix b/pkgs/by-name/g-/g-golf-adw-1-examples/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    libadwaita
> +  ];
> +
> +  buildPhase = ''
> +    pushd . && cd ./examples/adw-1/demo/
> +    ${glib.dev}/bin/glib-compile-resources --target g-resources g-resources.xml
> +    popd
> +  '';

```suggestion
  sourceRoot = "${src}/examples/adw-1/demo";

  buildPhase = ''
    glib-compile-resources --target g-resources g-resources.xml
  '';
```
https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-sourceRoot

Also add `glib` (without specifying output) to `nativeBuildInputs`
