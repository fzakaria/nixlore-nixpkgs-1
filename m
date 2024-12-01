From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phel: 0.13.0 -> 0.16.0
Date: Sun, 01 Dec 2024 07:45:28 +0000
Message-ID: <314348.c2509618056@nixpkgs.nixlore.dev>
In-Reply-To: <314348@nixpkgs.nixlore.dev>
References: <314348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314348#issuecomment-2509618056
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current issue:

```
❯ nix-build -A phel
this derivation will be built:
  /nix/store/xjx3lm1fwn2szw664zm3ljqvwjlk9c1g-phel-0.15.3.drv
building '/nix/store/xjx3lm1fwn2szw664zm3ljqvwjlk9c1g-phel-0.15.3.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/0zn6zi083c6n47h1r649y7jcllx3lciv-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Executing composerInstallConfigureHook
Setting COMPOSER_ROOT_VERSION to 0.15.3
Finished composerInstallConfigureHook
Running phase: buildPhase
Executing composerInstallBuildHook
Finished composerInstallBuildHook
Running phase: checkPhase
Executing composerInstallCheckHook
Finished composerInstallCheckHook
Running phase: installPhase
Executing composerInstallInstallHook
Creating symlink bin/phel...
Finished composerInstallInstallHook
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3
checking for references to /build/ in /nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3...
patching script interpreter paths in /nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3
/nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3/share/php/phel/bin/phel: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/984l3766rj86khyvc38yhy0wx81qgdax-php-with-extensions-8.3.14/bin/php"
/nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3/share/php/phel/vendor/bin/gacela: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/984l3766rj86khyvc38yhy0wx81qgdax-php-with-extensions-8.3.14/bin/php"
/nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3/share/php/phel/vendor/gacela-project/gacela/bin/gacela: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/984l3766rj86khyvc38yhy0wx81qgdax-php-with-extensions-8.3.14/bin/php"
rewriting symlink /nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3/bin/phel to be relative to /nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3
Running phase: installCheckPhase
Phel v0.15.2
/nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3
❯ ./result/bin/phel 

Warning: mkdir(): Read-only file system in /nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3/share/php/phel/vendor/gacela-project/gacela/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php on line 84

In AbstractPhpFileCache.php line 87:
                                                                                                                      
  Directory "/nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3/share/php/phel/bin/data/.cache" was not created  
                                                                                                                      


Warning: mkdir(): Read-only file system in /nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3/share/php/phel/vendor/gacela-project/gacela/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php on line 84

Fatal error: Uncaught RuntimeException: Directory "/nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3/share/php/phel/bin/data/.cache" was not created in /nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3/share/php/phel/vendor/gacela-project/gacela/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php:87
Stack trace:
#0 /nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3/share/php/phel/vendor/gacela-project/gacela/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php(69): Gacela\Framework\ClassResolver\Cache\AbstractPhpFileCache->getAbsoluteCacheFilename()
#1 /nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3/share/php/phel/vendor/gacela-project/gacela/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php(19): Gacela\Framework\ClassResolver\Cache\AbstractPhpFileCache->getExistingCache()
#2 /nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3/share/php/phel/vendor/gacela-project/gacela/src/Framework/DocBlockResolver/DocBlockResolverCache.php(38): Gacela\Framework\ClassResolver\Cache\AbstractPhpFileCache->__construct('/nix/store/7x42...')
#3 /nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3/share/php/phel/vendor/gacela-project/gacela/src/Framework/DocBlockResolver/DocBlockResolver.php(52): Gacela\Framework\DocBlockResolver\DocBlockResolverCache::getCacheInstance()
#4 /nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3/share/php/phel/vendor/gacela-project/gacela/src/Framework/DocBlockResolver/DocBlockResolver.php(40): Gacela\Framework\DocBlockResolver\DocBlockResolver->getClassName('getFactory')
#5 /nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3/share/php/phel/vendor/gacela-project/gacela/src/Framework/DocBlockResolverAwareTrait.php(29): Gacela\Framework\DocBlockResolver\DocBlockResolver->getDocBlockResolvable('getFactory')
#6 /nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3/share/php/phel/src/php/Console/Infrastructure/ConsoleBootstrap.php(25): Phel\Console\Infrastructure\ConsoleBootstrap->__call('getFactory', Array)
#7 /nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3/share/php/phel/bin/phel(45): Phel\Console\Infrastructure\ConsoleBootstrap->run()
#8 /nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3/share/php/phel/bin/phel(46): {closure}()
#9 {main}
  thrown in /nix/store/7x42d0rq5phc2mq8xh3vgvzp645h5f3h-phel-0.15.3/share/php/phel/vendor/gacela-project/gacela/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php on line 87
```

A cache directory is being created in the Nix store which is immutable.

@Chemaclass hey hi ! Is there a way to configure this cache directory with an environment variable or some other thing?

Thank you!
