From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windows11-fonts: init at 10.0.26100.1742-3, windows10-fonts: init at 10.0.19045.2006-1
Date: Sat, 09 Aug 2025 14:45:24 +0000
Message-ID: <315274.rc2264786989@nixpkgs.nixlore.dev>
In-Reply-To: <315274.r3103059472@nixpkgs.nixlore.dev>
References: <315274@nixpkgs.nixlore.dev> <315274.r3103059472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315274#discussion_r2264786989
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/windows-fonts/default.nix b/pkgs/data/fonts/windows-fonts/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +            in
> +            (''
> +              install -Dm644 ${source.${name}} -t ${outHome}/share/fonts/truetype
> +              ln -s ${outHome}/share/fonts/truetype/*.{ttf,ttc} $out/share/fonts/truetype
> +              install -Dm644 Windows/System32/Licenses/neutral/*/*/license.rtf -t ${outHome}/share/licenses
> +            '')
> +          )
> +        )

I recognize that it is probably subjective which one is more hedious than the other, but I don't like this code generation at all. I would replace this with `__structuredAttrs = true;`. You can use an associative array to get output paths in that case. See another (rather, the only other?) example in Nixpkgs: https://github.com/NixOS/nixpkgs/blob/240db6aa316f1ba7ffcee7cff12de6838e577ec3/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix#L288-L294

However, the language list is still too complicated for bash associative arrays. I can see two options:

1. `mapAttrs` them into an attrset of space-separated file names, do word split in bash
2. invert the map, make them `{ "font.ttf" = "language"; ... }` instead
