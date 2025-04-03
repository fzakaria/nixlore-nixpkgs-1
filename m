From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Thu, 03 Apr 2025 14:28:32 +0000
Message-ID: <287852.rc2027133555@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc2026755595@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc2026755595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r2027133555
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/mk-vocab.nix b/pkgs/development/compilers/factor-lang/mk-vocab.nix
> @@ -0,0 +1,65 @@
> [...]
> +      #    single-vocab packages.
> +      attrs.installPhase or ''
> +        runHook preInstall
> +        mkdir -p "$out/lib/factor/${finalAttrs.vocabRoot}/${finalAttrs.vocabName}"
> +        if [ -d "lib/factor/${finalAttrs.vocabRoot}/${finalAttrs.vocabName}" ]; then
> +            for f in lib/factor/* ; do
> +                if [ -d "$f" ]; then
> +                    cp -r "$f" "$out/lib/factor"

There is no Bashism involved, this is pure POSIX sh code. Yet, I liked the idea. :)
