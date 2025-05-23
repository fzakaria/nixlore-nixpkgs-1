From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rm empty inherit
Date: Fri, 23 May 2025 03:42:44 +0000
Message-ID: <408584.rc2103730550@nixpkgs.nixlore.dev>
In-Reply-To: <408584.rc2103725065@nixpkgs.nixlore.dev>
References: <408584@nixpkgs.nixlore.dev> <408584.rc2103725065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408584#discussion_r2103730550
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/geany/with-vte.nix b/pkgs/applications/editors/geany/with-vte.nix
> @@ -24,5 +24,15 @@ symlinkJoin {
> [...]
> +      longDescription
> +      homepage
> +      license
> +      maintainers
> +      platforms
> +      mainProgram
> +      ;
> +  };

geany-with-vte don't have the same set of outputs as geany, so if you try to change this line to `inherit (geany) meta;`, Nix won't be happy:

```log
error: derivation '/nix/store/n6ip70wal4jpd6hr75nk4ps4l40ym8bl-geany-with-vte-2.0.drv' does not have wanted outputs 'man'
```
