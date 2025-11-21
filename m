From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Fri, 21 Nov 2025 15:30:42 +0000
Message-ID: <422308.rc2550142465@nixpkgs.nixlore.dev>
In-Reply-To: <422308.patch.d4485a79a777@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev> <422308.patch.d4485a79a777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#discussion_r2550142465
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

Ouch, I'm honestly shocked that this is necessary now.

Not only do we need to keep a patchset from PHP up-to-date, it also produces more warnings than upstream? That might be an explanation for why this is maintained downstream at least :melting_face:

Even better, with lexbor 2.6 the `dom` extension still builds,  but the tests are broken:
```
php-dom> =====================================================================
php-dom> TEST RESULT SUMMARY
php-dom> ---------------------------------------------------------------------
php-dom> Exts skipped    :     0
php-dom> Exts tested     :    15
php-dom> ---------------------------------------------------------------------
php-dom> 
php-dom> Number of tests :   856               830
php-dom> Tests skipped   :    26 (  3.0%) --------
php-dom> Tests warned    :     0 (  0.0%) (  0.0%)
php-dom> Tests failed    :    11 (  1.3%) (  1.3%)
php-dom> Tests passed    :   819 ( 95.7%) ( 98.7%)
php-dom> ---------------------------------------------------------------------
php-dom> Time taken      : 16.538 seconds
php-dom> =====================================================================
php-dom> 
php-dom> =====================================================================
php-dom> FAILED TEST SUMMARY
php-dom> ---------------------------------------------------------------------
php-dom> <template> element nesting [tests/modern/common/template_nested.phpt]
php-dom> <template> element no default namespace [tests/modern/common/template_no_default_ns.phpt]
php-dom> <template> element contents do not participate in DOM [tests/modern/common/template_participation.phpt]
php-dom> <template> element renaming [tests/modern/common/template_rename.phpt]
php-dom> Test DOM\Element::closest() method: legit cases [tests/modern/css_selectors/closest.phpt]
php-dom> CSS Selectors - Pseudo classes: has [tests/modern/css_selectors/pseudo_classes_has.phpt]
php-dom> CSS Selectors - Pseudo classes: is/where [tests/modern/css_selectors/pseudo_classes_is_where.phpt]
php-dom> CSS Selectors - Pseudo classes: links [tests/modern/css_selectors/pseudo_classes_links.phpt]
php-dom> CSS Selectors - Pseudo classes: nth-child [tests/modern/css_selectors/pseudo_classes_nth_child.phpt]
php-dom> CSS Selectors - Pseudo classes: nth-child of [tests/modern/css_selectors/pseudo_classes_nth_child_of.phpt]
php-dom> Test writing Element::$outerHTML on HTML documents [tests/modern/html/parser/Element_outerHTML.phpt]
php-dom> =====================================================================
php-dom> make: *** [Makefile:134: test] Error 1
```
What's the longterm strategy for this given that some patches are considered "php-specific"?
