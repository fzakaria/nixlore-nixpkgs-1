From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marwaita-icons: init at 5.0
Date: Fri, 28 Jun 2024 14:33:43 +0000
Message-ID: <322645.rc1658852686@nixpkgs.nixlore.dev>
In-Reply-To: <322645.patch.92f973586453@nixpkgs.nixlore.dev>
References: <322645@nixpkgs.nixlore.dev> <322645.patch.92f973586453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322645#discussion_r1658852686
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marwaita-icons/package.nix b/pkgs/by-name/ma/marwaita-icons/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    for theme in $out/share/icons/*; do
> +      gtk-update-icon-cache "$theme"
> +    done
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = gitUpdater { };

```suggestion
```

`nix-update-script` is enough. This derivation should be updated automatically without adding it.
