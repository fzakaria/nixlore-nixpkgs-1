From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restinio: fix cross compilation
Date: Thu, 26 Dec 2024 17:13:21 +0000
Message-ID: <368300.c2562962794@nixpkgs.nixlore.dev>
In-Reply-To: <368300@nixpkgs.nixlore.dev>
References: <368300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368300#issuecomment-2562962794
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disagree. Building the tests is a good test in and of itself.

You are right, building the tests is a good idea even when cross-compiling. My concern was actually making it compile without trying to run the executables in `buildPhase`. Turns out it's pretty easy to do with Catch2.
It's possible to specify whether to run the test executables for discovery after build or before testing: https://github.com/catchorg/Catch2/blob/0321d2fce328b5e2ad106a8230ff20e0d5bf5501/docs/cmake-integration.md?plain=1#L208

```patch
diff --git a/pkgs/by-name/re/restinio/package.nix b/pkgs/by-name/re/restinio/package.nix
index 3f4a00491f13..0d267b42cc1f 100644
--- a/pkgs/by-name/re/restinio/package.nix
+++ b/pkgs/by-name/re/restinio/package.nix
@@ -54,12 +54,13 @@ stdenv.mkDerivation (finalAttrs: {
         ]
     );
 
-  checkInputs = [
+  buildInputs = [
     catch2_3
   ];
 
   cmakeDir = "../dev";
   cmakeFlags = [
+    "-DCMAKE_CATCH_DISCOVER_TESTS_DISCOVERY_MODE=PRE_TEST"
     "-DRESTINIO_TEST=ON"
     "-DRESTINIO_SAMPLE=OFF"
     "-DRESTINIO_BENCHMARK=OFF"
```

With this change I can build `restinio` successfully without binfmt.
