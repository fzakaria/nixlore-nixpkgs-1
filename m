From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marwaita-icons: init at 5.0
Date: Sat, 29 Jun 2024 10:39:33 +0000
Message-ID: <322645.rc1659754015@nixpkgs.nixlore.dev>
In-Reply-To: <322645.rc1658852686@nixpkgs.nixlore.dev>
References: <322645@nixpkgs.nixlore.dev> <322645.rc1658852686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322645#discussion_r1659754015
X-GitHub-Login: romildo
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

But as far as I known, it will not discover new updates by itself without an update script. It would rely on repology been updated, for instance.
