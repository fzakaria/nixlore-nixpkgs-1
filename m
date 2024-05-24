From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: init at 1.12.3
Date: Fri, 24 May 2024 13:38:03 +0000
Message-ID: <308503.rc1613502056@nixpkgs.nixlore.dev>
In-Reply-To: <308503.patch.3e8ec09e4a37@nixpkgs.nixlore.dev>
References: <308503@nixpkgs.nixlore.dev> <308503.patch.3e8ec09e4a37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308503#discussion_r1613502056
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  postInstall = ''
> +    mv "$out/bin/pyright" "$out/bin/basedpyright"
> +    mv "$out/bin/pyright-langserver" "$out/bin/basedpyright-langserver"
> +  '';
> +
> +  dontNpmBuild = true;
> +
> +  passthru.updateScript = nix-update-script { };

Does this update script work properly?
The original pyright has its own script.
