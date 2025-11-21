From: "ndossche" <ndossche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Fri, 21 Nov 2025 16:21:46 +0000
Message-ID: <422308.rc2550305056@nixpkgs.nixlore.dev>
In-Reply-To: <422308.rc2550142465@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev> <422308.rc2550142465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#discussion_r2550305056
X-GitHub-Login: ndossche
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

> Ouch, I'm honestly shocked that this is necessary now.

I don't understand how you're running into this now. Nothing conceptually changed between 8.4 and 8.5. It's just that the lexbor component moved from ext/dom to ext/lexbor.

How are you actually using the Lexbor library? Did you just removed the bundled code from ext/lexbor and replace it with the regular code?

> it also produces more warnings than upstream? 

It doesn't on our CI.

> That might be an explanation for why this is maintained downstream at least 🫠

Who is "downstream" in this case?

> Even better, with lexbor 2.6 the dom extension still builds, but the tests are broken:

Please share the actual test output (i.e. pass `--show-diff` to the PHP test runner).
