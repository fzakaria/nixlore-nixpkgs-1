From: "cornedor" <cornedor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-ctypes: cannot build (Do not inherit LC_CTYPE from environment [tests/lc_ctype_inheritance.phpt])
Date: Tue, 15 Apr 2025 13:17:00 +0000
Message-ID: <398486.c2805027873@nixpkgs.nixlore.dev>
In-Reply-To: <398486@nixpkgs.nixlore.dev>
References: <398486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398486#issuecomment-2805027873
X-GitHub-Login: cornedor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol The test is still being run, and thus still failing. This should be available on unstable by now right?

Details
```
❯ nix shell github:nixos/nixpkgs/nixpkgs-unstable#php84
error: builder for '/nix/store/aqs5pvir19i6i1m3rcz9cjd5c90hkzz3-php-ctype-8.4.6.drv' failed with exit code 2;
       last 25 log lines:
       > =====================================================================
       > TIME END 2025-04-15 13:15:09
       >
       > =====================================================================
       > TEST RESULT SUMMARY
       > ---------------------------------------------------------------------
       > Exts skipped    :     0
       > Exts tested     :    12
       > ---------------------------------------------------------------------
       >
       > Number of tests :    49                49
       > Tests skipped   :     0 (  0.0%) --------
       > Tests warned    :     0 (  0.0%) (  0.0%)
       > Tests failed    :     1 (  2.0%) (  2.0%)
       > Tests passed    :    48 ( 98.0%) ( 98.0%)
       > ---------------------------------------------------------------------
       > Time taken      : 0.447 seconds
       > =====================================================================
       >
       > =====================================================================
       > FAILED TEST SUMMARY
       > ---------------------------------------------------------------------
       > Do not inherit LC_CTYPE from environment [tests/lc_ctype_inheritance.phpt]
       > =====================================================================
       > make: *** [Makefile:133: test] Error 1
       For full logs, run:
         nix log /nix/store/aqs5pvir19i6i1m3rcz9cjd5c90hkzz3-php-ctype-8.4.6.drv
error: 1 dependencies of derivation '/nix/store/jh61f3n5dbr7058gsrnxcyj9b7l8f1mm-php-extra-init-8.4.6.ini.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zglwkqfkaivfvsc0pi823gdgic9a5022-php-with-extensions-8.4.6.drv' failed to build

```
