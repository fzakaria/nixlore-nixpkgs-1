From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: init at v1.4.0
Date: Sat, 07 Jun 2025 19:41:07 +0000
Message-ID: <414826.rc2134106105@nixpkgs.nixlore.dev>
In-Reply-To: <414826.patch.7715d4a90898@nixpkgs.nixlore.dev>
References: <414826@nixpkgs.nixlore.dev> <414826.patch.7715d4a90898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414826#discussion_r2134106105
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      ps: with ps; [
> +        pillow
> +        pycairo
> +        pygobject3
> +        pygobject-stubs
> +      ]
> +    ))
> +  ];

```suggestion
  nativeBuildInputs = [
        meson
    ninja
    wrapGAppsHook4
    blueprint-compiler
    desktop-file-utils
    gobject-introspection
  ];

  dependencies = with python3Packages; [
      pillow
      pycairo
      pygobject3
      pygobject-stubs
    ];
```

if you build this as a python application, you can use the `dependencies` definition. Currently, this will almost certainly not produce a runnable executable on cross.
