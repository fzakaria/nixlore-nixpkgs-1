From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: init at `8.4.240320`
Date: Sat, 30 Mar 2024 11:53:23 +0000
Message-ID: <299777.rc1545311238@nixpkgs.nixlore.dev>
In-Reply-To: <299777.patch.559ba6bb59b4@nixpkgs.nixlore.dev>
References: <299777@nixpkgs.nixlore.dev> <299777.patch.559ba6bb59b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299777#discussion_r1545311238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +        patchelf \
> +          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
> +          $IDADIR/$bb
> +
> +        wrapProgram \
> +          $IDADIR/$bb \
> +          --set QT_PLUGIN_PATH "$IDADIR/plugins/platforms" \
> +          --set LD_LIBRARY_PATH "$IDADIR:${lib.makeLibraryPath libraries}"

```suggestion
        wrapProgram $IDADIR/$bb \
          --prefix QT_PLUGIN_PATH "$IDADIR/plugins/platforms" \
          --set LD_LIBRARY_PATH "$IDADIR:${lib.makeLibraryPath libraries}"
```

otherwise we break already loaded qt plugins
