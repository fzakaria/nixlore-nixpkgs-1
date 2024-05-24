From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phel: 0.13.0 -> 0.16.0
Date: Fri, 24 May 2024 19:56:47 +0000
Message-ID: <314348.c2130267518@nixpkgs.nixlore.dev>
In-Reply-To: <314348@nixpkgs.nixlore.dev>
References: <314348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314348#issuecomment-2130267518
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's something broken in `phel` at the moment:

```
❯ ./result/bin/phel repl

Warning: mkdir(): Read-only file system in /nix/store/m2ajihm61qrwc28c8f4zzzkf1m0ymq95-phel-0.14.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php on line 79

In AbstractPhpFileCache.php line 82:
                                                                                                                      
  Directory "/nix/store/m2ajihm61qrwc28c8f4zzzkf1m0ymq95-phel-0.14.0/share/php/phel/bin/data/.cache" was not created  
                                                                                                                      


Warning: mkdir(): Read-only file system in /nix/store/m2ajihm61qrwc28c8f4zzzkf1m0ymq95-phel-0.14.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php on line 79

Fatal error: Uncaught RuntimeException: Directory "/nix/store/m2ajihm61qrwc28c8f4zzzkf1m0ymq95-phel-0.14.0/share/php/phel/bin/data/.cache" was not created in /nix/store/m2ajihm61qrwc28c8f4zzzkf1m0ymq95-phel-0.14.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php:82
Stack trace:
#0 /nix/store/m2ajihm61qrwc28c8f4zzzkf1m0ymq95-phel-0.14.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php(64): Gacela\Framework\ClassResolver\Cache\AbstractPhpFileCache->getAbsoluteCacheFilename()
#1 /nix/store/m2ajihm61qrwc28c8f4zzzkf1m0ymq95-phel-0.14.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php(17): Gacela\Framework\ClassResolver\Cache\AbstractPhpFileCache->getExistingCache()
#2 /nix/store/m2ajihm61qrwc28c8f4zzzkf1m0ymq95-phel-0.14.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/DocBlockResolver/DocBlockResolverCache.php(38): Gacela\Framework\ClassResolver\Cache\AbstractPhpFileCache->__construct('/nix/store/m2aj...')
#3 /nix/store/m2ajihm61qrwc28c8f4zzzkf1m0ymq95-phel-0.14.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/DocBlockResolver/DocBlockResolver.php(53): Gacela\Framework\DocBlockResolver\DocBlockResolverCache::getCacheInstance()
#4 /nix/store/m2ajihm61qrwc28c8f4zzzkf1m0ymq95-phel-0.14.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/DocBlockResolver/DocBlockResolver.php(41): Gacela\Framework\DocBlockResolver\DocBlockResolver->getClassName('getFactory')
#5 /nix/store/m2ajihm61qrwc28c8f4zzzkf1m0ymq95-phel-0.14.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/DocBlockResolverAwareTrait.php(30): Gacela\Framework\DocBlockResolver\DocBlockResolver->getDocBlockResolvable('getFactory')
#6 /nix/store/m2ajihm61qrwc28c8f4zzzkf1m0ymq95-phel-0.14.0/share/php/phel/src/php/Console/Infrastructure/ConsoleBootstrap.php(25): Phel\Console\Infrastructure\ConsoleBootstrap->__call('getFactory', Array)
#7 /nix/store/m2ajihm61qrwc28c8f4zzzkf1m0ymq95-phel-0.14.0/share/php/phel/bin/phel(45): Phel\Console\Infrastructure\ConsoleBootstrap->run()
#8 /nix/store/m2ajihm61qrwc28c8f4zzzkf1m0ymq95-phel-0.14.0/share/php/phel/bin/phel(46): {closure}()
#9 {main}
  thrown in /nix/store/m2ajihm61qrwc28c8f4zzzkf1m0ymq95-phel-0.14.0/share/php/phel/vendor/gacela-project/gacela/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php on line 82
```

It tries to create a cache directory in the same directory of the source files.

@Chemaclass Hi mate! Long time no see :) Do you have an idea on how to solve this issue ?
