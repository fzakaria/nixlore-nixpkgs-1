From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblake3: use older tbb version on macOS
Date: Wed, 26 Mar 2025 07:27:36 +0000
Message-ID: <393048.c2753460054@nixpkgs.nixlore.dev>
In-Reply-To: <393048@nixpkgs.nixlore.dev>
References: <393048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393048#issuecomment-2753460054
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is very reproducible when switching nixpkgs in the nix flake. It breaks the test suite:
```console
$ uname
Darwin evo 24.1.0 Darwin Kernel Version 24.1.0: Thu Oct 10 21:02:26 PDT 2024; root:xnu-11215.41.3~2/RELEASE_ARM64_T8122 arm64 arm Darwin
$ commit 866e193fbcd284a2385352a03dc57b040c762fb0
Author: Jörg Thalheim <joerg@thalheim.io>
Date:   Wed Mar 26 08:25:39 2025 +0100

    switch to nixpkgs master

diff --git flake.lock flake.lock
index ce484a67a..377d7e88b 100644
--- flake.lock
+++ flake.lock
@@ -63,16 +63,16 @@
     },
     "nixpkgs": {
       "locked": {
-        "lastModified": 1734359947,
-        "narHash": "sha256-1Noao/H+N8nFB4Beoy8fgwrcOQLVm9o4zKW1ODaqK9E=",
+        "lastModified": 1742972947,
+        "narHash": "sha256-o4PBZUmfxqxc1OzyWY/N4ftJgD5WhHPbKlBNwtP3P6g=",
         "owner": "NixOS",
         "repo": "nixpkgs",
-        "rev": "48d12d5e70ee91fe8481378e540433a7303dbf6a",
+        "rev": "c019b5d0a53e2f1bcefdb4a631b997ca2adb8200",
         "type": "github"
       },
       "original": {
         "owner": "NixOS",
-        "ref": "release-24.11",
+        "ref": "master",
         "repo": "nixpkgs",
         "type": "github"
       }
diff --git flake.nix flake.nix
index 094df9776..d8bf23936 100644
--- flake.nix
+++ flake.nix
@@ -1,7 +1,7 @@
 {
   description = "The purely functional package manager";
 
-  inputs.nixpkgs.url = "github:NixOS/nixpkgs/release-24.11";
+  inputs.nixpkgs.url = "github:NixOS/nixpkgs/master";
 
   inputs.nixpkgs-regression.url = "github:NixOS/nixpkgs/215d4d0fd80ca5163643b03a33fde804a29cc1e2";
   inputs.nixpkgs-23-11.url = "github:NixOS/nixpkgs/a62e6edd6d5e1fa0329b8653c801147986f8d446";


$ nix build github:Mic92/nix-1/test-unstable
error: builder for '/nix/store/5jzhlzvcz53ivyckg4zi1a3r8g4y74z7-nix-util-tests-run.drv' failed with exit code 139;
       last 25 log lines:
       >
       > [----------] 7 tests from LevenshteinDistance/LevenshteinDistanceTest
       > [ RUN      ] LevenshteinDistance/LevenshteinDistanceTest.CorrectlyComputed/0
       > [       OK ] LevenshteinDistance/LevenshteinDistanceTest.CorrectlyComputed/0 (0 ms)
       > [ RUN      ] LevenshteinDistance/LevenshteinDistanceTest.CorrectlyComputed/1
       > [       OK ] LevenshteinDistance/LevenshteinDistanceTest.CorrectlyComputed/1 (0 ms)
       > [ RUN      ] LevenshteinDistance/LevenshteinDistanceTest.CorrectlyComputed/2
       > [       OK ] LevenshteinDistance/LevenshteinDistanceTest.CorrectlyComputed/2 (0 ms)
       > [ RUN      ] LevenshteinDistance/LevenshteinDistanceTest.CorrectlyComputed/3
       > [       OK ] LevenshteinDistance/LevenshteinDistanceTest.CorrectlyComputed/3 (0 ms)
       > [ RUN      ] LevenshteinDistance/LevenshteinDistanceTest.CorrectlyComputed/4
       > [       OK ] LevenshteinDistance/LevenshteinDistanceTest.CorrectlyComputed/4 (0 ms)
       > [ RUN      ] LevenshteinDistance/LevenshteinDistanceTest.CorrectlyComputed/5
       > [       OK ] LevenshteinDistance/LevenshteinDistanceTest.CorrectlyComputed/5 (0 ms)
       > [ RUN      ] LevenshteinDistance/LevenshteinDistanceTest.CorrectlyComputed/6
       > [       OK ] LevenshteinDistance/LevenshteinDistanceTest.CorrectlyComputed/6 (0 ms)
       > [----------] 7 tests from LevenshteinDistance/LevenshteinDistanceTest (0 ms total)
       >
       > [----------] Global test environment tear-down
       > [==========] 351 tests from 76 test suites ran. (61 ms total)
       > [  PASSED  ] 351 tests.
       >
       >   YOU HAVE 1 DISABLED TEST
       >
       > /private/tmp/nix-build-nix-util-tests-run.drv-0/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 2: 45373 Segmentation fault: 11  /nix/store/a49zhkfkvmy6wqdxnchr8wnc1hqnw2sd-exec/bin/exec /nix/store/382danbkwfh584vy6000ym88w8pnjsii-nix-util-tests-2.28.0pre/bin/nix-util-tests
       For full logs, run:
         nix log /nix/store/5jzhlzvcz53ivyckg4zi1a3r8g4y74z7-nix-util-tests-run.drv
error: 1 dependencies of derivation '/nix/store/55bpiab3q86ns78w1imr9djnszr8ibnb-nix-2.28.0pre20250326_866e193.drv' failed to build

```
