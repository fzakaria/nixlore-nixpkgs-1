From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] build-support/php: init `buildComposerProject2` and `mkComposerRepository2`
Date: Wed, 15 May 2024 10:17:59 +0000
Message-ID: <308059.c2112125000@nixpkgs.nixlore.dev>
In-Reply-To: <308059@nixpkgs.nixlore.dev>
References: <308059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308059#issuecomment-2112125000
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce the issue locally, everything works perfectly.
```
❯ nix build .#n98-magerun2 -L
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
source> trying https://github.com/netz98/n98-magerun2/archive/7.4.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> 100  334k    0  334k    0     0   452k      0 --:--:-- --:--:-- --:--:--  452k
source> unpacking source archive /build/7.4.0.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/qjf9h9x1ly6cxdahs4l8v3p4hmcjkmjs-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-OPvyZ0r7Zt4PC+rmRtBm9EkbaE4PeovnUHrhzXUqT8E=
error: 1 dependencies of derivation '/nix/store/3pwlh2ajn0b6n4h2y000d1abgysns74j-n98-magerun2-7.4.0.drv' failed to build
❯ nix build .#n98-magerun2 -L
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
composer> Running phase: unpackPhase
composer> unpacking source archive /nix/store/kpvwkqgcb8xdm7zwb49kdfkl93wcp7fz-source
composer> source root is source
composer> Running phase: patchPhase
composer> Running phase: updateAutotoolsGnuConfigScriptsPhase
composer> Running phase: configurePhase
composer> Executing composerRepositoryConfigureHook
composer> Finished composerRepositoryConfigureHook
composer> Running phase: buildPhase
composer> Executing composerRepositoryBuildHook
composer> Setting COMPOSER_ROOT_VERSION to 2.7.6
composer> Installing dependencies from lock file
composer> Verifying lock file contents can be installed on current platform.
composer> Package operations: 28 installs, 0 updates, 0 removals
composer>   - Downloading composer/ca-bundle (1.5.0)
composer>   - Downloading symfony/polyfill-php80 (v1.29.0)
composer>   - Downloading symfony/deprecation-contracts (v2.5.3)
composer>   - Downloading symfony/finder (v5.4.35)
composer>   - Downloading composer/pcre (2.1.3)
composer>   - Downloading composer/class-map-generator (1.1.1)
composer>   - Downloading composer/metadata-minifier (1.0.0)
composer>   - Downloading composer/semver (3.4.0)
composer>   - Downloading composer/spdx-licenses (1.5.8)
composer>   - Downloading psr/log (1.1.4)
composer>   - Downloading composer/xdebug-handler (3.0.4)
composer>   - Downloading justinrainbow/json-schema (v5.2.13)
composer>   - Downloading react/promise (v3.1.0)
composer>   - Downloading seld/jsonlint (1.10.2)
composer>   - Downloading seld/phar-utils (1.2.1)
composer>   - Downloading seld/signal-handler (2.0.2)
composer>   - Downloading symfony/polyfill-mbstring (v1.29.0)
composer>   - Downloading symfony/polyfill-intl-normalizer (v1.29.0)
composer>   - Downloading symfony/polyfill-intl-grapheme (v1.29.0)
composer>   - Downloading symfony/polyfill-ctype (v1.29.0)
composer>   - Downloading symfony/string (v5.4.36)
composer>   - Downloading psr/container (1.1.1)
composer>   - Downloading symfony/service-contracts (v2.5.3)
composer>   - Downloading symfony/polyfill-php73 (v1.29.0)
composer>   - Downloading symfony/console (v5.4.36)
composer>   - Downloading symfony/filesystem (v5.4.38)
composer>   - Downloading symfony/polyfill-php81 (v1.29.0)
composer>   - Downloading symfony/process (v5.4.36)
composer>   - Installing composer/ca-bundle (1.5.0): Extracting archive
composer>   - Installing symfony/polyfill-php80 (v1.29.0): Extracting archive
composer>   - Installing symfony/deprecation-contracts (v2.5.3): Extracting archive
composer>   - Installing symfony/finder (v5.4.35): Extracting archive
composer>   - Installing composer/pcre (2.1.3): Extracting archive
composer>   - Installing composer/class-map-generator (1.1.1): Extracting archive
composer>   - Installing composer/metadata-minifier (1.0.0): Extracting archive
composer>   - Installing composer/semver (3.4.0): Extracting archive
composer>   - Installing composer/spdx-licenses (1.5.8): Extracting archive
composer>   - Installing psr/log (1.1.4): Extracting archive
composer>   - Installing composer/xdebug-handler (3.0.4): Extracting archive
composer>   - Installing justinrainbow/json-schema (v5.2.13): Extracting archive
composer>   - Installing react/promise (v3.1.0): Extracting archive
composer>   - Installing seld/jsonlint (1.10.2): Extracting archive
composer>   - Installing seld/phar-utils (1.2.1): Extracting archive
composer>   - Installing seld/signal-handler (2.0.2): Extracting archive
composer>   - Installing symfony/polyfill-mbstring (v1.29.0): Extracting archive
composer>   - Installing symfony/polyfill-intl-normalizer (v1.29.0): Extracting archive
composer>   - Installing symfony/polyfill-intl-grapheme (v1.29.0): Extracting archive
composer>   - Installing symfony/polyfill-ctype (v1.29.0): Extracting archive
composer>   - Installing symfony/string (v5.4.36): Extracting archive
composer>   - Installing psr/container (1.1.1): Extracting archive
composer>   - Installing symfony/service-contracts (v2.5.3): Extracting archive
composer>   - Installing symfony/polyfill-php73 (v1.29.0): Extracting archive
composer>   - Installing symfony/console (v5.4.36): Extracting archive
composer>   - Installing symfony/filesystem (v5.4.38): Extracting archive
composer>   - Installing symfony/polyfill-php81 (v1.29.0): Extracting archive
composer>   - Installing symfony/process (v5.4.36): Extracting archive
composer> Generating optimized autoload files
composer> 23 packages you are using are looking for funding.
composer> Use the `composer fund` command to find out more!
composer> Finished composerRepositoryBuildHook
composer> Running phase: checkPhase
composer> Executing composerRepositoryCheckHook
composer> Finished composerRepositoryCheckHook
composer> Running phase: installPhase
composer> Executing composerRepositoryInstallHook
composer> Finished composerRepositoryInstallHook
composer> Running phase: fixupPhase
composer> shrinking RPATHs of ELF executables and libraries in /nix/store/cpkh2c9j5pz25xj8xi9pry7z3hsvlgcx-composer-2.7.6-composer-repository
composer> checking for references to /build/ in /nix/store/cpkh2c9j5pz25xj8xi9pry7z3hsvlgcx-composer-2.7.6-composer-repository...
composer> Running phase: unpackPhase
composer> unpacking source archive /nix/store/kpvwkqgcb8xdm7zwb49kdfkl93wcp7fz-source
composer> source root is source
composer> Running phase: patchPhase
composer> Running phase: updateAutotoolsGnuConfigScriptsPhase
composer> Running phase: configurePhase
composer> Executing composerInstallConfigureHook
composer> Validating consistency between composer.lock and /nix/store/cpkh2c9j5pz25xj8xi9pry7z3hsvlgcx-composer-2.7.6-composer-repository/composer.lock
composer> Finished composerInstallConfigureHook
composer> Running phase: buildPhase
composer> Executing composerInstallBuildHook
composer> Finished composerInstallBuildHook
composer> Running phase: checkPhase
composer> Executing composerInstallCheckHook
composer> Finished composerInstallCheckHook
composer> Running phase: installPhase
composer> Executing composerInstallInstallHook
composer> Setting COMPOSER_ROOT_VERSION to 2.7.6
composer> Creating symlink bin/composer...
composer> Finished composerInstallInstallHook
composer> Running phase: fixupPhase
composer> shrinking RPATHs of ELF executables and libraries in /nix/store/fb7b06i8x4mnys7phki0k7a8l0x5s1ij-composer-2.7.6
composer> shrinking /nix/store/fb7b06i8x4mnys7phki0k7a8l0x5s1ij-composer-2.7.6/bin/composer
composer> checking for references to /build/ in /nix/store/fb7b06i8x4mnys7phki0k7a8l0x5s1ij-composer-2.7.6...
composer> patching script interpreter paths in /nix/store/fb7b06i8x4mnys7phki0k7a8l0x5s1ij-composer-2.7.6
composer> /nix/store/fb7b06i8x4mnys7phki0k7a8l0x5s1ij-composer-2.7.6/share/php/composer/bin/compile: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/ps88z7qqb3l6dvmj9nyb0ylra1p9500l-php-with-extensions-8.2.18/bin/php"
composer> /nix/store/fb7b06i8x4mnys7phki0k7a8l0x5s1ij-composer-2.7.6/share/php/composer/bin/composer: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/ps88z7qqb3l6dvmj9nyb0ylra1p9500l-php-with-extensions-8.2.18/bin/php"
composer> /nix/store/fb7b06i8x4mnys7phki0k7a8l0x5s1ij-composer-2.7.6/share/php/composer/vendor/bin/validate-json: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/ps88z7qqb3l6dvmj9nyb0ylra1p9500l-php-with-extensions-8.2.18/bin/php"
composer> /nix/store/fb7b06i8x4mnys7phki0k7a8l0x5s1ij-composer-2.7.6/share/php/composer/vendor/bin/jsonlint: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/ps88z7qqb3l6dvmj9nyb0ylra1p9500l-php-with-extensions-8.2.18/bin/php"
composer> /nix/store/fb7b06i8x4mnys7phki0k7a8l0x5s1ij-composer-2.7.6/share/php/composer/vendor/seld/jsonlint/bin/jsonlint: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/ps88z7qqb3l6dvmj9nyb0ylra1p9500l-php-with-extensions-8.2.18/bin/php"
composer> /nix/store/fb7b06i8x4mnys7phki0k7a8l0x5s1ij-composer-2.7.6/share/php/composer/vendor/justinrainbow/json-schema/bin/validate-json: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/ps88z7qqb3l6dvmj9nyb0ylra1p9500l-php-with-extensions-8.2.18/bin/php"
composer> rewriting symlink /nix/store/fb7b06i8x4mnys7phki0k7a8l0x5s1ij-composer-2.7.6/bin/.composer-wrapped to be relative to /nix/store/fb7b06i8x4mnys7phki0k7a8l0x5s1ij-composer-2.7.6
n98-magerun2> Running phase: unpackPhase
n98-magerun2> unpacking source archive /nix/store/f9as274m6anlggip0dli15xz6p87nw2l-source
n98-magerun2> source root is source
n98-magerun2> Running phase: patchPhase
n98-magerun2> Running phase: updateAutotoolsGnuConfigScriptsPhase
n98-magerun2> Running phase: configurePhase
n98-magerun2> Executing composerRepositoryConfigureHook
n98-magerun2> Finished composerRepositoryConfigureHook
n98-magerun2> Running phase: buildPhase
n98-magerun2> Executing composerRepositoryBuildHook
n98-magerun2> Setting COMPOSER_ROOT_VERSION to 7.4.0
n98-magerun2> Installing dependencies from lock file
n98-magerun2> Verifying lock file contents can be installed on current platform.
n98-magerun2> Package operations: 32 installs, 0 updates, 0 removals
n98-magerun2>   - Downloading dflydev/dot-access-data (v3.0.2)
n98-magerun2>   - Downloading symfony/deprecation-contracts (v2.5.3)
n98-magerun2>   - Downloading psr/container (1.1.2)
n98-magerun2>   - Downloading fakerphp/faker (v1.23.1)
n98-magerun2>   - Downloading laminas/laminas-stdlib (3.13.0)
n98-magerun2>   - Downloading laminas/laminas-servicemanager (3.17.0)
n98-magerun2>   - Downloading symfony/polyfill-mbstring (v1.29.0)
n98-magerun2>   - Downloading laminas/laminas-filter (2.22.0)
n98-magerun2>   - Downloading n98/junit-xml (1.1.0)
n98-magerun2>   - Downloading symfony/polyfill-php80 (v1.29.0)
n98-magerun2>   - Downloading symfony/polyfill-intl-normalizer (v1.29.0)
n98-magerun2>   - Downloading symfony/polyfill-intl-grapheme (v1.29.0)
n98-magerun2>   - Downloading symfony/polyfill-ctype (v1.29.0)
n98-magerun2>   - Downloading symfony/string (v5.4.36)
n98-magerun2>   - Downloading symfony/service-contracts (v2.5.3)
n98-magerun2>   - Downloading symfony/polyfill-php73 (v1.29.0)
n98-magerun2>   - Downloading symfony/console (v5.4.36)
n98-magerun2>   - Downloading pbergman/tree-helper (1.0.2)
n98-magerun2>   - Downloading symfony/var-dumper (v5.4.36)
n98-magerun2>   - Downloading nikic/php-parser (v5.0.2)
n98-magerun2>   - Downloading psy/psysh (v0.12.3)
n98-magerun2>   - Downloading rmccue/requests (v2.0.11)
n98-magerun2>   - Downloading psr/event-dispatcher (1.0.0)
n98-magerun2>   - Downloading symfony/event-dispatcher-contracts (v2.5.3)
n98-magerun2>   - Downloading symfony/event-dispatcher (v5.4.35)
n98-magerun2>   - Downloading symfony/finder (v5.4.35)
n98-magerun2>   - Downloading symfony/process (v5.4.36)
n98-magerun2>   - Downloading symfony/translation-contracts (v2.5.3)
n98-magerun2>   - Downloading symfony/polyfill-php81 (v1.29.0)
n98-magerun2>   - Downloading symfony/validator (v5.4.38)
n98-magerun2>   - Downloading symfony/yaml (v5.4.35)
n98-magerun2>   - Downloading twig/twig (v3.9.3)
n98-magerun2>   - Installing dflydev/dot-access-data (v3.0.2): Extracting archive
n98-magerun2>   - Installing symfony/deprecation-contracts (v2.5.3): Extracting archive
n98-magerun2>   - Installing psr/container (1.1.2): Extracting archive
n98-magerun2>   - Installing fakerphp/faker (v1.23.1): Extracting archive
n98-magerun2>   - Installing laminas/laminas-stdlib (3.13.0): Extracting archive
n98-magerun2>   - Installing laminas/laminas-servicemanager (3.17.0): Extracting archive
n98-magerun2>   - Installing symfony/polyfill-mbstring (v1.29.0): Extracting archive
n98-magerun2>   - Installing laminas/laminas-filter (2.22.0): Extracting archive
n98-magerun2>   - Installing n98/junit-xml (1.1.0): Extracting archive
n98-magerun2>   - Installing symfony/polyfill-php80 (v1.29.0): Extracting archive
n98-magerun2>   - Installing symfony/polyfill-intl-normalizer (v1.29.0): Extracting archive
n98-magerun2>   - Installing symfony/polyfill-intl-grapheme (v1.29.0): Extracting archive
n98-magerun2>   - Installing symfony/polyfill-ctype (v1.29.0): Extracting archive
n98-magerun2>   - Installing symfony/string (v5.4.36): Extracting archive
n98-magerun2>   - Installing symfony/service-contracts (v2.5.3): Extracting archive
n98-magerun2>   - Installing symfony/polyfill-php73 (v1.29.0): Extracting archive
n98-magerun2>   - Installing symfony/console (v5.4.36): Extracting archive
n98-magerun2>   - Installing pbergman/tree-helper (1.0.2): Extracting archive
n98-magerun2>   - Installing symfony/var-dumper (v5.4.36): Extracting archive
n98-magerun2>   - Installing nikic/php-parser (v5.0.2): Extracting archive
n98-magerun2>   - Installing psy/psysh (v0.12.3): Extracting archive
n98-magerun2>   - Installing rmccue/requests (v2.0.11): Extracting archive
n98-magerun2>   - Installing psr/event-dispatcher (1.0.0): Extracting archive
n98-magerun2>   - Installing symfony/event-dispatcher-contracts (v2.5.3): Extracting archive
n98-magerun2>   - Installing symfony/event-dispatcher (v5.4.35): Extracting archive
n98-magerun2>   - Installing symfony/finder (v5.4.35): Extracting archive
n98-magerun2>   - Installing symfony/process (v5.4.36): Extracting archive
n98-magerun2>   - Installing symfony/translation-contracts (v2.5.3): Extracting archive
n98-magerun2>   - Installing symfony/polyfill-php81 (v1.29.0): Extracting archive
n98-magerun2>   - Installing symfony/validator (v5.4.38): Extracting archive
n98-magerun2>   - Installing symfony/yaml (v5.4.35): Extracting archive
n98-magerun2>   - Installing twig/twig (v3.9.3): Extracting archive
n98-magerun2> Generating optimized autoload files
n98-magerun2> Class N98\Magento\Command\Developer\decryptCommand located in ./src/N98/Magento/Command/Developer/DecryptCommand.php does not comply with psr-4 autoloading standard. Skipping.
n98-magerun2> 23 packages you are using are looking for funding.
n98-magerun2> Use the `composer fund` command to find out more!
n98-magerun2> Finished composerRepositoryBuildHook
n98-magerun2> Running phase: checkPhase
n98-magerun2> Executing composerRepositoryCheckHook
n98-magerun2> Finished composerRepositoryCheckHook
n98-magerun2> Running phase: installPhase
n98-magerun2> Executing composerRepositoryInstallHook
n98-magerun2> Finished composerRepositoryInstallHook
n98-magerun2> Running phase: fixupPhase
n98-magerun2> shrinking RPATHs of ELF executables and libraries in /nix/store/z7mfqlwhicdclf1d9x4v7alvz9rf6np5-n98-magerun2-7.4.0-composer-repository
n98-magerun2> checking for references to /build/ in /nix/store/z7mfqlwhicdclf1d9x4v7alvz9rf6np5-n98-magerun2-7.4.0-composer-repository...
error: hash mismatch in fixed-output derivation '/nix/store/zil47alqk073j0xc6xznb2nrmzf4kgml-n98-magerun2-7.4.0-composer-repository.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-E2V5ARNCmGOmGGctfcjpW49cxFBcWyJEodBNjHhKQ+w=
error: 1 dependencies of derivation '/nix/store/qgcjf9ybfin4dmj743jpq956nn1g2v84-n98-magerun2-7.4.0.drv' failed to build
❯ nix build .#n98-magerun2 -L
n98-magerun2> Running phase: unpackPhase
n98-magerun2> unpacking source archive /nix/store/f9as274m6anlggip0dli15xz6p87nw2l-source
n98-magerun2> source root is source
n98-magerun2> Running phase: patchPhase
n98-magerun2> Running phase: updateAutotoolsGnuConfigScriptsPhase
n98-magerun2> Running phase: configurePhase
n98-magerun2> Executing composerInstallConfigureHook
n98-magerun2> Validating consistency between composer.lock and /nix/store/q9al60h0hsjg5jfb4jp6l1r29qr1wm9f-n98-magerun2-7.4.0-composer-repository/composer.lock
n98-magerun2> Finished composerInstallConfigureHook
n98-magerun2> Running phase: buildPhase
n98-magerun2> Executing composerInstallBuildHook
n98-magerun2> Finished composerInstallBuildHook
n98-magerun2> Running phase: checkPhase
n98-magerun2> Executing composerInstallCheckHook
n98-magerun2> Finished composerInstallCheckHook
n98-magerun2> Running phase: installPhase
n98-magerun2> Executing composerInstallInstallHook
n98-magerun2> Setting COMPOSER_ROOT_VERSION to 7.4.0
n98-magerun2> Creating symlink bin/n98-magerun2...
n98-magerun2> Finished composerInstallInstallHook
n98-magerun2> Running phase: fixupPhase
n98-magerun2> shrinking RPATHs of ELF executables and libraries in /nix/store/0zwav2b6wwrsxakh4hjl0h17y2hrq3s8-n98-magerun2-7.4.0
n98-magerun2> checking for references to /build/ in /nix/store/0zwav2b6wwrsxakh4hjl0h17y2hrq3s8-n98-magerun2-7.4.0...
n98-magerun2> patching script interpreter paths in /nix/store/0zwav2b6wwrsxakh4hjl0h17y2hrq3s8-n98-magerun2-7.4.0
n98-magerun2> /nix/store/0zwav2b6wwrsxakh4hjl0h17y2hrq3s8-n98-magerun2-7.4.0/share/php/n98-magerun2/bin/n98-magerun2: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/ps88z7qqb3l6dvmj9nyb0ylra1p9500l-php-with-extensions-8.2.18/bin/php"
n98-magerun2> /nix/store/0zwav2b6wwrsxakh4hjl0h17y2hrq3s8-n98-magerun2-7.4.0/share/php/n98-magerun2/vendor/psy/psysh/bin/psysh: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/ps88z7qqb3l6dvmj9nyb0ylra1p9500l-php-with-extensions-8.2.18/bin/php"
n98-magerun2> /nix/store/0zwav2b6wwrsxakh4hjl0h17y2hrq3s8-n98-magerun2-7.4.0/share/php/n98-magerun2/vendor/bin/psysh: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/ps88z7qqb3l6dvmj9nyb0ylra1p9500l-php-with-extensions-8.2.18/bin/php"
n98-magerun2> /nix/store/0zwav2b6wwrsxakh4hjl0h17y2hrq3s8-n98-magerun2-7.4.0/share/php/n98-magerun2/vendor/bin/generate-deps-for-config-factory: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/ps88z7qqb3l6dvmj9nyb0ylra1p9500l-php-with-extensions-8.2.18/bin/php"
n98-magerun2> /nix/store/0zwav2b6wwrsxakh4hjl0h17y2hrq3s8-n98-magerun2-7.4.0/share/php/n98-magerun2/vendor/bin/yaml-lint: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/ps88z7qqb3l6dvmj9nyb0ylra1p9500l-php-with-extensions-8.2.18/bin/php"
n98-magerun2> /nix/store/0zwav2b6wwrsxakh4hjl0h17y2hrq3s8-n98-magerun2-7.4.0/share/php/n98-magerun2/vendor/bin/var-dump-server: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/ps88z7qqb3l6dvmj9nyb0ylra1p9500l-php-with-extensions-8.2.18/bin/php"
n98-magerun2> /nix/store/0zwav2b6wwrsxakh4hjl0h17y2hrq3s8-n98-magerun2-7.4.0/share/php/n98-magerun2/vendor/bin/php-parse: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/ps88z7qqb3l6dvmj9nyb0ylra1p9500l-php-with-extensions-8.2.18/bin/php"
n98-magerun2> /nix/store/0zwav2b6wwrsxakh4hjl0h17y2hrq3s8-n98-magerun2-7.4.0/share/php/n98-magerun2/vendor/bin/generate-factory-for-class: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/ps88z7qqb3l6dvmj9nyb0ylra1p9500l-php-with-extensions-8.2.18/bin/php"
n98-magerun2> /nix/store/0zwav2b6wwrsxakh4hjl0h17y2hrq3s8-n98-magerun2-7.4.0/share/php/n98-magerun2/vendor/symfony/var-dumper/Resources/bin/var-dump-server: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/ps88z7qqb3l6dvmj9nyb0ylra1p9500l-php-with-extensions-8.2.18/bin/php"
n98-magerun2> /nix/store/0zwav2b6wwrsxakh4hjl0h17y2hrq3s8-n98-magerun2-7.4.0/share/php/n98-magerun2/vendor/symfony/yaml/Resources/bin/yaml-lint: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/ps88z7qqb3l6dvmj9nyb0ylra1p9500l-php-with-extensions-8.2.18/bin/php"
n98-magerun2> /nix/store/0zwav2b6wwrsxakh4hjl0h17y2hrq3s8-n98-magerun2-7.4.0/share/php/n98-magerun2/vendor/nikic/php-parser/bin/php-parse: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/ps88z7qqb3l6dvmj9nyb0ylra1p9500l-php-with-extensions-8.2.18/bin/php"
n98-magerun2> /nix/store/0zwav2b6wwrsxakh4hjl0h17y2hrq3s8-n98-magerun2-7.4.0/share/php/n98-magerun2/vendor/laminas/laminas-servicemanager/bin/generate-deps-for-config-factory: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/ps88z7qqb3l6dvmj9nyb0ylra1p9500l-php-with-extensions-8.2.18/bin/php"
n98-magerun2> /nix/store/0zwav2b6wwrsxakh4hjl0h17y2hrq3s8-n98-magerun2-7.4.0/share/php/n98-magerun2/vendor/laminas/laminas-servicemanager/bin/generate-factory-for-class: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/ps88z7qqb3l6dvmj9nyb0ylra1p9500l-php-with-extensions-8.2.18/bin/php"
n98-magerun2> rewriting symlink /nix/store/0zwav2b6wwrsxakh4hjl0h17y2hrq3s8-n98-magerun2-7.4.0/bin/n98-magerun2 to be relative to /nix/store/0zwav2b6wwrsxakh4hjl0h17y2hrq3s8-n98-magerun2-7.4.0
❯ ./result/bin/n98-magerun2 --version
n98-magerun2 7.4.0 (commit: @git_commit_short@) by netz98 GmbH
~/C/N/nixpkgs > build-support/php/remove-composer-local-repo-plugin +2 -2 [!] ❯
```
