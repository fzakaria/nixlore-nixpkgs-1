From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockbook-desktop: init at 0.9.15
Date: Fri, 20 Dec 2024 08:08:39 +0000
Message-ID: <365059.rc1893606159@nixpkgs.nixlore.dev>
In-Reply-To: <365059.rc1887715538@nixpkgs.nixlore.dev>
References: <365059@nixpkgs.nixlore.dev> <365059.rc1887715538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365059#discussion_r1893606159
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lockbook-desktop/package.nix b/pkgs/by-name/lo/lockbook-desktop/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +      "Utility"
> +    ];
> +  };
> +
> +  postInstall = ''
> +    mv $out/bin/lockbook-linux $out/bin/lockbook-desktop
> +    install -D public_site/favicon.svg $out/share/icons/hicolor/scalable/apps/lockbook.svg
> +    patchelf --add-rpath "${lib.makeLibraryPath buildInputs}" $out/bin/lockbook-desktop

Have you tried making a wrapper with `--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ ... ]}`? Alternatively `autoPatchelfHook` also allows you to add things to the RPATH by setting the `runtimeDependencies` attribute
