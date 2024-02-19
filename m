From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx-gui: init at 0.1.1
Date: Mon, 19 Feb 2024 22:57:37 +0000
Message-ID: <289576.rc1495073700@nixpkgs.nixlore.dev>
In-Reply-To: <289576.patch.6c0be8466e8f@nixpkgs.nixlore.dev>
References: <289576@nixpkgs.nixlore.dev> <289576.patch.6c0be8466e8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289576#discussion_r1495073700
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apx-gui/package.nix b/pkgs/by-name/ap/apx-gui/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nativeBuildInputs = [
> +    appstream-glib
> +    desktop-file-utils
> +    gobject-introspection
> +    meson
> +    ninja
> +    pkg-config
> +    python3

```suggestion
    (python3.withPackages (ps: [ ps.pygobject3 ]))
```

And there's no need to manually set PYTHONPATH.
