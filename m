From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aqualung: init at 2.0
Date: Fri, 23 May 2025 12:06:10 +0000
Message-ID: <410096.rc2104451488@nixpkgs.nixlore.dev>
In-Reply-To: <410096.patch.13bb3e179fbe@nixpkgs.nixlore.dev>
References: <410096@nixpkgs.nixlore.dev> <410096.patch.13bb3e179fbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410096#discussion_r2104451488
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aq/aqualung/package.nix b/pkgs/by-name/aq/aqualung/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +    license = lib.licenses.gpl2;
> +    mainProgram = "aqualung";
> +    maintainers = with lib.maintainers; [ amiryal ];
> +    platforms = lib.platforms.all;
> +    broken = lib.any (p: p.meta.broken or false) [
> +      gtk3
> +      libxml2
> +    ];

This shouldn't be necessary - it already is the case that a package is broken if any of its dependencies are broken
