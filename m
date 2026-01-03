From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-multiple-choice: add missing runtime dependencies
Date: Sat, 03 Jan 2026 22:45:15 +0000
Message-ID: <380878.rc2659192527@nixpkgs.nixlore.dev>
In-Reply-To: <380878.patch.448c6d24b9ee@nixpkgs.nixlore.dev>
References: <380878@nixpkgs.nixlore.dev> <380878.patch.448c6d24b9ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380878#discussion_r2659192527
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-multiple-choice/package.nix b/pkgs/by-name/au/auto-multiple-choice/package.nix
> @@ -93,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: rec {
>        ]
>      }:"$out/share/perl5 \
>      --prefix XDG_DATA_DIRS : "$out/share:$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH" \
> -    --prefix PATH : "$out/bin" \
> +    --prefix PATH : "$out/bin:${ghostscript}/bin:${netpbm}/bin" \


```suggestion
    --prefix PATH : ${lib.makeBinPath [
      (placeholder "out")
      ghostscript
      netpbm
     ]} \
```
