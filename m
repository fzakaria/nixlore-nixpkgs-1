From: "awarrenlove" <awarrenlove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_php83Extensions.swoole_5.0.3_=E2=86=92_5.1.?= =?utf-8?q?1?=
Date: Fri, 15 Dec 2023 12:17:22 +0000
Message-ID: <274454.c1857794041@nixpkgs.nixlore.dev>
In-Reply-To: <274454@nixpkgs.nixlore.dev>
References: <274454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274454#issuecomment-1857794041
X-GitHub-Login: awarrenlove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 5.1.0 fixed compatibility of this extension with PHP 8.3, so the current version 5.0.3 is unusable with PHP 8.3. It outputs these build warnings/errors

```
In file included from /private/tmp/nix-build-php-swoole-5.0.3.drv-0/source/ext-src/php_swoole.cc:16:
In file included from /private/tmp/nix-build-php-swoole-5.0.3.drv-0/source/ext-src/php_swoole_cxx.h:19:
/private/tmp/nix-build-php-swoole-5.0.3.drv-0/source/ext-src/php_swoole_private.h:927:9: error: no matching function for call to 'php_>
        php_url_encode_hash_ex(HASH_OF(zdata), formstr, NULL, 0, NULL, 0, NULL, 0, NULL, NULL, (int) PHP_QUERY_RFC1738);
        ^~~~~~~~~~~~~~~~~~~~~~
/nix/store/1pcghr2r5lv6wsszp0l6ildih94s84vw-php-8.3.0-dev/include/php/ext/standard/php_http.h:24:13: note: candidate function not viab>
PHPAPI void php_url_encode_hash_ex(HashTable *ht, smart_str *formstr,
            ^
In file included from /private/tmp/nix-build-php-swoole-5.0.3.drv-0/source/ext-src/php_swoole.cc:30:
/private/tmp/nix-build-php-swoole-5.0.3.drv-0/source/ext-src/stubs/php_swoole_ex_arginfo.h:16:35: warning: incomplete universal charac>
        ZEND_ARG_OBJ_INFO(0, ctx, Swoole\\NameResolver\\Context, 0)
                                         ^
/private/tmp/nix-build-php-swoole-5.0.3.drv-0/source/ext-src/stubs/php_swoole_ex_arginfo.h:20:34: warning: incomplete universal charac>
        ZEND_ARG_OBJ_INFO(0, ns, Swoole\\NameResolver, 0)
                                        ^
2 warnings and 1 error generated.
make: *** [Makefile:210: ext-src/php_swoole.lo] Error 1
```
