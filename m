From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: fix nixpkgs-manual not being built under `index.html`
Date: Tue, 20 May 2025 09:34:17 +0000
Message-ID: <400816.rc2097492303@nixpkgs.nixlore.dev>
In-Reply-To: <400816.patch.266a0779af01@nixpkgs.nixlore.dev>
References: <400816@nixpkgs.nixlore.dev> <400816.patch.266a0779af01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400816#discussion_r2097492303
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
> @@ -96,15 +95,14 @@ stdenvNoCC.mkDerivation (
> [...]
>  
>        cp ${roboto.src}/web/Roboto\[ital\,wdth\,wght\].ttf "$dest/Roboto.ttf"
>  
>        cp ${epub} "$dest/nixpkgs-manual.epub"
>  
>        mkdir -p $out/nix-support/
> -      echo "doc manual $dest manual.html" >> $out/nix-support/hydra-build-products
> +      echo "doc manual $dest index.html" >> $out/nix-support/hydra-build-products

Not sure who else is may be relying that, but it's probably okay since hydra builds its own URL to that file.
