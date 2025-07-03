From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.vld: 0.18.0-unstable-2024-08-22 -> 0.19.0
Date: Thu, 03 Jul 2025 12:01:09 +0000
Message-ID: <421801.c3032008115@nixpkgs.nixlore.dev>
In-Reply-To: <421801@nixpkgs.nixlore.dev>
References: <421801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421801#issuecomment-3032008115
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately 8.1 still fails :disappointed: . Let's leave it as broken.

```
building '/nix/store/pamyik2f5sfahq555kn8r6g2b06z3gjm-php-vld-0.19.0.drv'...
error: builder for '/nix/store/pamyik2f5sfahq555kn8r6g2b06z3gjm-php-vld-0.19.0.drv' failed with exit code 2;
       last 25 log lines:
       > /nix/store/x10nmia290zid4nssx0di46lwwbh7zqg-php-8.1.32-dev/include/php/Zend/zend_string.h:372:10: note: in expansion of macro 'ZSTR_LEN'
       >   372 |         (ZSTR_LEN(str) == sizeof(literal)-1 && !memcmp(ZSTR_VAL(str), literal, sizeof(literal) - 1))
       >       |          ^~~~~~~~
       > /build/source/srm_oparray.c:1135:21: note: in expansion of macro 'zend_string_equals_literal'
       >  1135 |                 if (zend_string_equals_literal(Z_PTR_P(func_name), "exit")) {
       >       |                     ^~~~~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/x10nmia290zid4nssx0di46lwwbh7zqg-php-8.1.32-dev/include/php/Zend/zend_string.h:66:31: warning: dereferencing 'void *' pointer
       >    66 | #define ZSTR_VAL(zstr)  (zstr)->val
       >       |                               ^~
       > /nix/store/x10nmia290zid4nssx0di46lwwbh7zqg-php-8.1.32-dev/include/php/Zend/zend_string.h:372:56: note: in expansion of macro 'ZSTR_VAL'
       >   372 |         (ZSTR_LEN(str) == sizeof(literal)-1 && !memcmp(ZSTR_VAL(str), literal, sizeof(literal) - 1))
       >       |                                                        ^~~~~~~~
       > /build/source/srm_oparray.c:1135:21: note: in expansion of macro 'zend_string_equals_literal'
       >  1135 |                 if (zend_string_equals_literal(Z_PTR_P(func_name), "exit")) {
       >       |                     ^~~~~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/x10nmia290zid4nssx0di46lwwbh7zqg-php-8.1.32-dev/include/php/Zend/zend_string.h:66:31: error: request for member 'val' in something not a structure or union
       >    66 | #define ZSTR_VAL(zstr)  (zstr)->val
       >       |                               ^~
       > /nix/store/x10nmia290zid4nssx0di46lwwbh7zqg-php-8.1.32-dev/include/php/Zend/zend_string.h:372:56: note: in expansion of macro 'ZSTR_VAL'
       >   372 |         (ZSTR_LEN(str) == sizeof(literal)-1 && !memcmp(ZSTR_VAL(str), literal, sizeof(literal) - 1))
       >       |                                                        ^~~~~~~~
       > /build/source/srm_oparray.c:1135:21: note: in expansion of macro 'zend_string_equals_literal'
       >  1135 |                 if (zend_string_equals_literal(Z_PTR_P(func_name), "exit")) {
       >       |                     ^~~~~~~~~~~~~~~~~~~~~~~~~~
       > make: *** [Makefile:213: srm_oparray.lo] Error 1
       For full logs, run:
         nix log /nix/store/pamyik2f5sfahq555kn8r6g2b06z3gjm-php-vld-0.19.0.drv
error: 1 dependencies of derivation '/nix/store/w9cs0xbvwkas6z86z0695kys6aqvxr14-review-shell.drv' failed to build
```
