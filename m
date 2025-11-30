From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Sun, 30 Nov 2025 16:49:09 +0000
Message-ID: <422308.rc2574169219@nixpkgs.nixlore.dev>
In-Reply-To: <422308.rc2550142465@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev> <422308.rc2550142465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#discussion_r2574169219
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -58,6 +58,43 @@ lib.makeScope pkgs.newScope (
> [...]
> +          (fetchpatch {
> +            url = "https://raw.githubusercontent.com/php/php-src/refs/heads/PHP-8.5.0/ext/lexbor/patches/0005-Shrink-size-of-static-binary-search-tree.patch";
> +            hash = "sha256-2Hhu6RGu5hBJjx+cfNsTiJQsuQy5KCcfvi3ed4Pzmv8=";
> +          })
> +          (fetchpatch {
> +            url = "https://raw.githubusercontent.com/php/php-src/refs/heads/PHP-8.5.0/ext/lexbor/patches/0006-Patch-out-unused-CSS-style-code.patch";
> +            hash = "sha256-aP6oAkw/CA+DdYlZRGhwJaKIuY6zt5IHFcxoz4x3xj8=";
> +          })

> I don't understand how you're running into this now. Nothing conceptually changed between 8.4 and 8.5. It's just that the lexbor component moved from ext/dom to ext/lexbor.

Perhaps this was just missed before?
We had to fix some build issues which is why this bubbled up now I guess.

> How are you actually using the Lexbor library? Did you just removed the bundled code from ext/lexbor and replace it with the regular code?

Ideally, we could just do this.
Right now, we inject a patched `pkgs.lexbor` ourselves.

But it's a marginal improvement over the current situation: generally, the problem with vendoring is that in case of e.g. security issues we're not done by patching the package, but we essentially have to check for vendored usage. Doing so in cases like this can be extremely painful, as observed with libwebp in the past for instance: https://github.com/NixOS/nixpkgs/issues/254798

I'm aware that this is a general issue with e.g. Rust & Go applications in nixpkgs, but I'd prefer to not expand the problem space to subsystems that weren't affected so far. Although I don't see much of a way around this right now.

cc @nixos/php opinions?
