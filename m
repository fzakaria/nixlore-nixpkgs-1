From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: fix nixpkgs-manual not being built under `index.html`
Date: Tue, 20 May 2025 09:33:31 +0000
Message-ID: <400816.rc2097490782@nixpkgs.nixlore.dev>
In-Reply-To: <400816.patch.266a0779af01@nixpkgs.nixlore.dev>
References: <400816@nixpkgs.nixlore.dev> <400816.patch.266a0779af01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400816#discussion_r2097490782
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
> @@ -96,15 +95,14 @@ stdenvNoCC.mkDerivation (
>  
>        dest="$out/share/doc/nixpkgs"
>        mkdir -p "$(dirname "$dest")"
> -      mv out "$dest"
> -      mv "$dest/index.html" "$dest/manual.html"
> +      cp -r out "$dest"

```suggestion
      mv out "$dest"
      cp "$dest/index.html" "$dest/manual.html"
```

As noted in the last comment, I think we should really just do this. Not *having* `manual.html` will break at least one consumer and produce work for nixos.org maintainers.
