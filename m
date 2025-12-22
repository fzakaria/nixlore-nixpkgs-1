From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Mon, 22 Dec 2025 21:47:26 +0000
Message-ID: <422308.rc2641338463@nixpkgs.nixlore.dev>
In-Reply-To: <422308.rc2550142465@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev> <422308.rc2550142465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#discussion_r2641338463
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

Btw regarding the int-conversion part that's apprently a hard error in the upstream build (and the reason we're adding a `-Wno-error=...`) here:

```
/build/source/source/lexbor/html/tokenizer/res.h:4945:45: warning: initialization of 'unsigned char' from 'void *' makes integer from pointer without a cast [-Wint-conversion]
 4945 |         {0x63, NULL, 0, 0, 0, 9839}, {0x79, NULL, 0, 9840, 0, 9841},
      |                                             ^~~~
/build/source/source/lexbor/html/tokenizer/res.h:4945:45: note: (near initialization for 'lxb_html_tokenizer_res_entities_sbst[9839].value[0]')
/build/source/source/lexbor/html/tokenizer/res.h:4945:54: warning: unsigned conversion from 'int' to 'unsigned char' changes value from '9840' to '112' [-Woverflow]
 4945 |         {0x63, NULL, 0, 0, 0, 9839}, {0x79, NULL, 0, 9840, 0, 9841},
      |                                                      ^~~~
/build/source/source/lexbor/html/tokenizer/res.h:4945:63: warning: unsigned conversion from 'int' to 'unsigned char' changes value from '9841' to '113' [-Woverflow]
 4945 |         {0x63, NULL, 0, 0, 0, 9839}, {0x79, NULL, 0, 9840, 0, 9841},
      |                                                               ^~~~
```
