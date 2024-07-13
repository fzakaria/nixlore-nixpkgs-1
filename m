From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: buildComposerProject fails due to a missing plug-in
Date: Sat, 13 Jul 2024 15:06:29 +0000
Message-ID: <326835.c2226946247@nixpkgs.nixlore.dev>
In-Reply-To: <326835@nixpkgs.nixlore.dev>
References: <326835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326835#issuecomment-2226946247
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that does appear to get me further (I would not guess that from the error):

```
Running phase: unpackPhase
unpacking source archive /nix/store/s8g454a7mk5xyhmly27hp3jmc06v5zf7-source
calling 'unpackCmd' function hook '_defaultUnpack' /nix/store/s8g454a7mk5xyhmly27hp3jmc06v5zf7-source
source root is source
calling 'postUnpack' function hook '_updateSourceDateEpochFromSourceRoot'
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
calling 'preConfigure' function hook 'composerRepositoryConfigureHook'
Executing composerRepositoryConfigureHook
Finished composerRepositoryConfigureHook
calling 'preConfigure' function hook '_multioutConfig'
Running phase: buildPhase
calling 'preBuild' function hook 'composerRepositoryBuildHook'
Executing composerRepositoryBuildHook
Setting COMPOSER_ROOT_VERSION to 0.0.1
  - Downloading guzzlehttp/guzzle (7.4.3)
  - Installing guzzlehttp/guzzle (7.4.3): Extracting archive
  - Downloading guzzlehttp/promises (1.5.1)
  - Installing guzzlehttp/promises (1.5.1): Extracting archive
  - Downloading guzzlehttp/psr7 (2.2.1)
  - Installing guzzlehttp/psr7 (2.2.1): Extracting archive
  - Downloading longman/telegram-bot (0.77.1)
  - Installing longman/telegram-bot (0.77.1): Extracting archive
  - Downloading psr/http-client (1.0.1)
  - Installing psr/http-client (1.0.1): Extracting archive
  - Downloading psr/http-factory (1.0.1)
  - Installing psr/http-factory (1.0.1): Extracting archive
  - Downloading psr/http-message (1.0.1)
  - Installing psr/http-message (1.0.1): Extracting archive
  - Downloading psr/log (3.0.0)
  - Installing psr/log (3.0.0): Extracting archive
  - Downloading ralouphie/getallheaders (3.0.3)
  - Installing ralouphie/getallheaders (3.0.3): Extracting archive
  - Downloading symfony/deprecation-contracts (v3.0.1)
  - Installing symfony/deprecation-contracts (v3.0.1): Extracting archive
Local repository has been successfully created in /build/source/repository
Finished composerRepositoryBuildHook
Running phase: checkPhase
calling 'preCheck' function hook 'composerRepositoryCheckHook'
Executing composerRepositoryCheckHook
Setting COMPOSER_ROOT_VERSION to 0.0.1

ERROR: composer files validation failed

The validation of the composer.json failed.
Make sure that the file composer.json is valid.

To address the issue efficiently, follow one of these steps:
  1. File an issue in the project's issue tracker with detailed information, and apply any available remote patches as a temporary solution (with fetchpatch).
  2. If an immediate fix is needed or if reporting upstream isn't suitable, develop a temporary local patch.
```
