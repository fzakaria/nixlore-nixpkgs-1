From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proverif: add interact support
Date: Fri, 04 Jul 2025 03:25:55 +0000
Message-ID: <421942.rc2184225780@nixpkgs.nixlore.dev>
In-Reply-To: <421942.patch.05af275e3a89@nixpkgs.nixlore.dev>
References: <421942@nixpkgs.nixlore.dev> <421942.patch.05af275e3a89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421942#discussion_r2184225780
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proverif/package.nix b/pkgs/by-name/pr/proverif/package.nix
> @@ -16,16 +21,44 @@ stdenv.mkDerivation rec {
> [...]
> +
>      install -D -t $out/bin proverif proveriftotex
>      install -D -t $out/share/emacs/site-lisp/ emacs/proverif.el
> +
> +    ${lib.optionalString enable_interact ''
> +      install -D -t $out/bin proverif_interact
> +      wrapProgram $out/bin/proverif_interact \
> +        --suffix PATH : ${lib.makeBinPath [ graphviz ]}

```suggestion
        --prefix PATH : ${lib.makeBinPath [ graphviz ]}
```
