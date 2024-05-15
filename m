From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Wed, 15 May 2024 09:35:34 +0000
Message-ID: <311299.rc1601307233@nixpkgs.nixlore.dev>
In-Reply-To: <311299.rc1600642438@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev> <311299.rc1600642438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#discussion_r1601307233
X-GitHub-Login: drupol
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

That works here:

```
❯ php-cs-fixer fix --rules=@PSR12 .
PHP CS Fixer 3.51.0 Insomnia by Fabien Potencier, Dariusz Ruminski and contributors.
PHP runtime: 8.2.19
Loaded config default.
 77/77 [▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓] 100%

   1) tests/unit/TypedIterableAggregateTest.php
   2) tests/unit/SortIterableAggregateTest.php
   3) tests/static-analysis/closure-iterator.php
   4) src/SortIterableAggregate.php
   5) src/RandomIterableAggregate.php
   6) src/ConcatIterableAggregate.php
   7) src/UnpackIterableAggregate.php
   8) src/FilterIterableAggregate.php
   9) src/NormalizeIterableAggregate.php
  10) src/ChunkIterableAggregate.php
  11) src/PackIterableAggregate.php
  12) src/InterruptableIterableIteratorAggregate.php
  13) src/MapIterableAggregate.php
  14) src/StringIteratorAggregate.php
  15) src/IterableIteratorAggregate.php
  16) src/RandomIntegerAggregate.php
  17) src/ReductionIterableAggregate.php
  18) src/MultipleIterableAggregate.php
  19) src/ReduceIterableAggregate.php
  20) src/LimitIterableAggregate.php
  21) stable-sort.php

Fixed 21 of 77 files in 0.387 seconds, 16.000 MB memory used
```
