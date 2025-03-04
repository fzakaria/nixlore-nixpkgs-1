From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] build-support/php: refactor build scripts
Date: Tue, 04 Mar 2025 17:49:09 +0000
Message-ID: <386757.c2698456377@nixpkgs.nixlore.dev>
In-Reply-To: <386757@nixpkgs.nixlore.dev>
References: <386757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386757#issuecomment-2698456377
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still have:
```
error: hash mismatch in fixed-output derivation '/nix/store/5lll6bycrhjbk6hb1mi4aar4z5qbm8jx-phel-composer-vendor-0.16.1.drv':
         specified: sha256-jcMfGPnGoSP8E1JXPEqKr53amV0d08GvGfe8niwM8Q4=
            got:    sha256-SDLpl2gBvtVjREfcy1WDFqsGRK1fKr2wKPuBkPhApNI
```

robo

```
error: hash mismatch in fixed-output derivation '/nix/store/yz6y50404489d98nw3plwd8g0ax6zwwc-robo-composer-vendor-5.1.0.drv':
         specified: sha256-PYtZy6c/Z1GTcYyfU77uJjXCzQSfBaNkon8kqGyVq+o=
            got:    sha256-vketnTu5VEgt3HBbtnTppWl3+sSSIsCB2MpvL27bxv4=
```
laravel
```
error: hash mismatch in fixed-output derivation '/nix/store/cqfxlj7b019hsmjrmnp1d7sj4524pvav-laravel-composer-vendor-5.9.2.drv':
         specified: sha256-jUg0hmkShzK1CAO3+Btqe3/5GFKVxRKDtIxmUuU3EdU=
            got:    sha256-Kid5Vp42Pme1AO9fI9e/f24Cdzi1uV8qEULFEvQDKnE=
```

after changing deployer version we get:

```
error: builder for '/nix/store/wklpss0dkv6fvd8hc8yyln4h0x7s7sxi-deployer-composer-vendor-7.5.12-unstable-2025-03-02.drv' failed with exit code 1;
       last 21 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/plnwsgpf90n0fw2ns99d5w7pjch1ya2r-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Executing composerVendorConfigureHook
       > Setting COMPOSER_ROOT_VERSION to 7.5.12-unstable-2025-03-02
       > Using `composer.lock` file from the source package
       > Finished composerVendorConfigureHook
       > Running phase: buildPhase
       > Executing composerVendorBuildHook
       > Setting some required environment variables for Composer...
       >
       > In VersionParser.php line 191:
       >                                                        
       >   Invalid version string "7.5.12-unstable-2025-03-02" 
```

phpinsights

```
       > /nix/store/gzvd1zr1ha2lwfa64zvjd2d35i43a3bp-phpinsights-2.12.0/share/php/phpinsights/vendor/squizlabs/php_codesniffer/bin/phpcs: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/823nis51bzhdaknvga9gf9fqz7sdv7n5-php-with-extensions-8.1.31/bin/php"
       > rewriting symlink /nix/store/gzvd1zr1ha2lwfa64zvjd2d35i43a3bp-phpinsights-2.12.0/bin/phpinsights to be relative to /nix/store/gzvd1zr1ha2lwfa64zvjd2d35i43a3bp-phpinsights-2.12.0
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > Did not find version 2.12.0 in the output of the command /nix/store/gzvd1zr1ha2lwfa64zvjd2d35i43a3bp-phpinsights-2.12.0/bin/phpinsights --version
       >
       > Fatal error: Composer detected issues in your platform: Your Composer dependencies require a PHP version ">= 8.2.0". You are running 8.1.31. in {{storeDir}}/share/php/phpinsights/vendor/composer/platform_check.php on line 24
       For full logs, run 'nix log /nix/store/raf1nrs4mchqa59zclwlr9ibaxrd4b6l-phpinsights-2.12.0.drv'.
```
