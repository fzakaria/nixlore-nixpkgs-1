From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] build-support/php: init `buildComposerProject2` and `mkComposerRepository2`
Date: Tue, 14 May 2024 21:34:35 +0000
Message-ID: <308059.c2111177740@nixpkgs.nixlore.dev>
In-Reply-To: <308059@nixpkgs.nixlore.dev>
References: <308059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308059#issuecomment-2111177740
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I tried converting n98-magerun2 here:
https://github.com/piotrkwiecinski/nixpkgs/commit/a9abba875b7670965aac95ea7d64ebfe63b3c82e

But I get an error during `nix-build -A n98-magerun2`:

```
cp: cannot stat '/nix/store/n84l495sbdklqwkc2pqsvnqmnr2xm4b6-n98-magerun2-7.4.0-composer-repository/composer.json': No such file or directory
```

I added ls -la to the hook:

```
Executing composerInstallConfigureHook
total 452
drwxr-xr-x 10 nixbld nixbld   4096 Jan  1  1970 .
drwx------  3 nixbld nixbld   4096 May 14 21:15 ..
drwxr-xr-x  6 nixbld nixbld   4096 Jan  1  1970 .ddev
drwxr-xr-x  2 nixbld nixbld   4096 Jan  1  1970 .devcontainer
drwxr-xr-x  5 nixbld nixbld   4096 Jan  1  1970 .github
-rw-r--r--  1 nixbld nixbld    317 Jan  1  1970 .gitignore
-rw-r--r--  1 nixbld nixbld    259 Jan  1  1970 .markdown-lint.yml
-rw-r--r--  1 nixbld nixbld   1039 Jan  1  1970 .php-cs-fixer.php
-rw-r--r--  1 nixbld nixbld    497 Jan  1  1970 .pre-commit-config.yaml
-rw-r--r--  1 nixbld nixbld     51 Jan  1  1970 .textlintrc
-rw-r--r--  1 nixbld nixbld    630 Jan  1  1970 .yaml-lint.yml
-rw-r--r--  1 nixbld nixbld  34450 Jan  1  1970 CHANGELOG.md
-rw-r--r--  1 nixbld nixbld   4958 Jan  1  1970 CODE_OF_CONDUCT.md
-rw-r--r--  1 nixbld nixbld   9658 Jan  1  1970 CONTRIBUTING.md
-rw-r--r--  1 nixbld nixbld   1086 Jan  1  1970 MIT-LICENSE.txt
-rw-r--r--  1 nixbld nixbld  47078 Jan  1  1970 README.md
-rw-r--r--  1 nixbld nixbld    685 Jan  1  1970 SECURITY.md
drwxr-xr-x  2 nixbld nixbld   4096 Jan  1  1970 bin
-rw-r--r--  1 nixbld nixbld    561 Jan  1  1970 box.json.dist
drwxr-xr-x  4 nixbld nixbld   4096 Jan  1  1970 build
-rwxr-xr-x  1 nixbld nixbld   3004 Jan  1  1970 build.sh
-rw-r--r--  1 nixbld nixbld    732 Jan  1  1970 captainhook.json
-rw-r--r--  1 nixbld nixbld   2288 Jan  1  1970 composer.json
-rw-r--r--  1 nixbld nixbld 219996 Jan  1  1970 composer.lock
-rw-r--r--  1 nixbld nixbld  28413 Jan  1  1970 config.yaml
-rw-r--r--  1 nixbld nixbld    175 Jan  1  1970 phpstan.neon.dist
-rw-r--r--  1 nixbld nixbld   1147 Jan  1  1970 phpunit.xml.dist
drwxr-xr-x  4 nixbld nixbld   4096 Jan  1  1970 res
-rw-r--r--  1 nixbld nixbld    687 Jan  1  1970 scoper.inc.php
drwxr-xr-x  3 nixbld nixbld   4096 Jan  1  1970 src
drwxr-xr-x  5 nixbld nixbld   4096 Jan  1  1970 tests
-rw-r--r--  1 nixbld nixbld      6 Jan  1  1970 version.txt
```

composer.json and composer.lock. Seems like the execution of composerInstallConfigureHook is not needed in this case.

Most likely I'm going something wrong
