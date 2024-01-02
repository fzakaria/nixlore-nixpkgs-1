From: "voidzero" <voidzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: PHP 8.3 with php-acpu
Date: Tue, 02 Jan 2024 11:45:20 +0000
Message-ID: <278243.c1873926204@nixpkgs.nixlore.dev>
In-Reply-To: <278243@nixpkgs.nixlore.dev>
References: <278243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278243#issuecomment-1873926204
X-GitHub-Login: voidzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @drupol thanks, I am getting the same output as before.
```
$ nix build --impure --expr "(import <nixpkgs> {}).php83.buildEnv { extensions = ({ enabled, all }: (enabled ++ (with all; [apcu bcmath gmp imagick opcache pdo pdo_pgsql redis]))); extraConfig = ''apcu.enable_cli=1''; }" --show-trace

error: builder for '/nix/store/9mvc08wnf8lvig8a8wc8mrhzy66s9a94-php-apcu-5.1.22.drv' failed with exit code 2;
       last 10 log lines:
       > ---------------------------------------------------------------------
       > Success parameters should respect property types [tests/typed_prop.phpt]
       > =====================================================================
       >
       > You may have found a problem in PHP.
       > This report can be saved and used to open an issue on the bug tracker at
       > https://github.com/php/php-src/issues
       > This gives us a better understanding of PHP's behavior.
       > Do you want to save this report in a file? [Yn]: Report saved to: /build/source/php_test_results_20240102_1144.txt
       > make: *** [Makefile:138: test] Error 1
       For full logs, run 'nix log /nix/store/9mvc08wnf8lvig8a8wc8mrhzy66s9a94-php-apcu-5.1.22.drv'.
error: 1 dependencies of derivation '/nix/store/4rh0daclxc6rqm7g2yhf64s4gcp1ic3y-php-extra-init-8.3.1.ini.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2fx3xq2yfci5c5jwkffs0f9sxjylpcsq-php-with-extensions-8.3.1.drv' failed to build
```
