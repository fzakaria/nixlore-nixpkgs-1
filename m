From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foldit: init at 52
Date: Wed, 18 Mar 2026 14:21:55 +0000
Message-ID: <390321.rc2953794728@nixpkgs.nixlore.dev>
In-Reply-To: <390321.rc2908571418@nixpkgs.nixlore.dev>
References: <390321@nixpkgs.nixlore.dev> <390321.rc2908571418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390321#discussion_r2953794728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foldit/package.nix b/pkgs/by-name/fo/foldit/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +    ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    mainProgram = "Foldit";
> +  };
> +
> +  stdenv = stdenvNoCC;
> +
> +  hotUpdates = (lib.importJSON ./hot-updates.json).${stdenv.hostPlatform.system} or { };

Why not? It should not matter if it throws something, the package is than just broken. Maybe you need to adjust meta.platforms, but just swallowing the error here looks wrong to me.
