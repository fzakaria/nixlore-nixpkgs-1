From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Thu, 03 Apr 2025 14:29:19 +0000
Message-ID: <287852.rc2027135372@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc2026801837@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc2026801837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r2027135372
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/mk-vocab.nix b/pkgs/development/compilers/factor-lang/mk-vocab.nix
> @@ -0,0 +1,65 @@
> [...]
> +                fi
> +            done
> +        elif [ -d "${finalAttrs.vocabName}" ]; then
> +            fname="${finalAttrs.vocabName}"
> +            base=$(basename "${finalAttrs.vocabName}")
> +            root=''${fname%$base}
> +            root=''${root:-.}
> +            for f in "$root"/* ; do

Implemented with find. It does clarify the command, IMO. Thanks!
