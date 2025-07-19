From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] g-golf: init at 0.8.5
Date: Sat, 19 Jul 2025 20:31:33 +0000
Message-ID: <410234.rc2217447648@nixpkgs.nixlore.dev>
In-Reply-To: <410234.patch.91aa338ee763@nixpkgs.nixlore.dev>
References: <410234@nixpkgs.nixlore.dev> <410234.patch.91aa338ee763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410234#discussion_r2217447648
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/g-/g-golf/package.nix b/pkgs/by-name/g-/g-golf/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  buildInputs = [
> +    gobject-introspection
> +  ];
> +
> +  postPatch = ''
> +    sed -i 's|libgirepository-1.0|${gobject-introspection}/lib/libgirepository-1.0.so|' g-golf/init.scm
> +    sed -i "s|libglib-2.0|${glib.out}/lib/libglib-2.0.so|" g-golf/init.scm
> +    sed -i "s|libgobject-2.0|${glib.out}/lib/libgobject-2.0.so|" g-golf/init.scm

I was able to get the equivalent working with 
```nix
env.LD_LIBRARY_PATH = lib.makeLibraryPath [
    gobject-introspection
    glib
];
```

If you also want to support cross-compilation, these libraries probably need to be retrieved from `buildPackages`.
