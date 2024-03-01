From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 01 Mar 2024 22:28:01 +0000
Message-ID: <287852.rc1509636832@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1509636832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/wrapper.nix b/pkgs/development/compilers/factor-lang/wrapper.nix
> @@ -0,0 +1,146 @@
> [...]
> +    unset GDK_PIXBUF_MODULE_FILE
> +    # Defined in gdk-pixbuf setup hook
> +    findGdkPixbufLoaders "${librsvg}"
> +    appendToVar wrapperArgs --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE"
> +  '') + ''
> +    appendToVar wrapperArgs --prefix LD_LIBRARY_PATH : \
> +        /run/opengl-driver/lib:${lib.makeLibraryPath libs} \
> +        --prefix PATH : ${lib.makeBinPath bins}

```suggestion
    appendToVar wrapperArgs \
      --prefix LD_LIBRARY_PATH : /run/opengl-driver/lib:${lib.makeLibraryPath libs} \
      --prefix PATH : ${lib.makeBinPath bins}
```

Can we avoid adding so many libraries to LD_LIBRARY_PATH and rather use patchelf? LD_LIBRARY_PATH can cause all kinds of issues
