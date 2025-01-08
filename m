From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sirula: 1.0.0-unstable -> 1.1.0
Date: Wed, 08 Jan 2025 05:36:38 +0000
Message-ID: <371977.rc1906503247@nixpkgs.nixlore.dev>
In-Reply-To: <371977.patch.e22fb5eb86f5@nixpkgs.nixlore.dev>
References: <371977@nixpkgs.nixlore.dev> <371977.patch.e22fb5eb86f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371977#discussion_r1906503247
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sirula/package.nix b/pkgs/by-name/si/sirula/package.nix
> @@ -1,42 +1,34 @@
> [...]
> -    maintainers = [ ];
> -    platforms = platforms.linux;
> +    license = [ lib.licenses.gpl3Plus ];
> +    maintainers = [ lib.maintainers.atagen ];
> +    platforms = lib.platforms.linux;
>    };
> +
> +  passthru.updateScript = nix-update-script { };

nit: meta should come last in a package, I recommend moving it up above `meta`
