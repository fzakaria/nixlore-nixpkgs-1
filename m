From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kshutdown: init at 5.91-beta
Date: Tue, 26 Mar 2024 10:47:01 +0000
Message-ID: <298729.rc1538993346@nixpkgs.nixlore.dev>
In-Reply-To: <298729.patch.fe78a1b27bb5@nixpkgs.nixlore.dev>
References: <298729@nixpkgs.nixlore.dev> <298729.patch.fe78a1b27bb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298729#discussion_r1538993346
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/kshutdown/package.nix b/pkgs/by-name/ks/kshutdown/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    description = "A graphical shutdown utility for Linux and Windows";
> +    mainProgram = "kshutdown";
> +    license = with lib.licenses; [ gpl3 ];
> +    maintainers = [ lib.maintainers.eymeric ];
> +  };
> +
> +  src = fetchurl {
> +    url = "https://sf.net/projects/kshutdown/files/KShutdown/5.91-beta/kshutdown-source${version}.zip/download";

Assuming the directory also follows the version, change `5.91-beta` to `${finalAttrs.version}` (ref my earlier comment about `finalAttrs`.
