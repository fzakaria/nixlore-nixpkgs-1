From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Wed, 15 May 2024 09:48:29 +0000
Message-ID: <311299.rc1601324540@nixpkgs.nixlore.dev>
In-Reply-To: <311299.rc1600642438@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev> <311299.rc1600642438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#discussion_r1601324540
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -274,6 +274,70 @@ rec {
> [...]
> +    string = value: "'${escapePHP value}'";
> +
> +    listContent = values: concatStringsSep ", " (map toPHP values);
> +    list = values: "[" + (listContent values) + "]";
> +
> +    attrsContent = values: pipe values [
> +      (mapAttrsToList (k: v: "${toPHP k} => ${toPHP v}"))
> +      (concatStringsSep ", ")

@drupol: Maybe I'm doing something wrong?
```
$ cat default.php
<?php

return ['attrs' => ['foo' => null],
'float' => 3.141000,
'int' => 10, 'str' => 'foo', 'hell' => ['attrs' => ['foo' => null], 'float' => 3.141000, 'int' => 10, 'str' => 'foo']];

$ php-cs-fixer fix --rules=@PSR12 default.php
PHP CS Fixer 3.51.0 Insomnia by Fabien Potencier, Dariusz Ruminski and contributors.
PHP runtime: 8.3.6
Loaded config default.
 1/1 [▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓] 100%


Fixed 0 of 1 files in 0.004 seconds, 14.000 MB memory used

$ cat default.php
<?php

return ['attrs' => ['foo' => null],
'float' => 3.141000,
'int' => 10, 'str' => 'foo', 'hell' => ['attrs' => ['foo' => null], 'float' => 3.141000, 'int' => 10, 'str' => 'foo']];
```
