From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctest_2_3: disable warn as error
Date: Sun, 10 Nov 2024 18:58:26 +0000
Message-ID: <355039.patch.75892c6fd97c@nixpkgs.nixlore.dev>
In-Reply-To: <355039@nixpkgs.nixlore.dev>
References: <355039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355039/commits/75892c6fd97c6981639e7834a7a7bf6f86a64934
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the development build is enabled for tests but also enables warn as
error which creates an error when building the tests on clang-19.
---
 pkgs/development/libraries/catch2/3.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/catch2/3.nix b/pkgs/development/libraries/catch2/3.nix
index b005dc3f8116..fe83ce36bf0b 100644
--- a/pkgs/development/libraries/catch2/3.nix
+++ b/pkgs/development/libraries/catch2/3.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DCATCH_DEVELOPMENT_BUILD=ON"
     "-DCATCH_BUILD_TESTING=${if doCheck then "ON" else "OFF"}"
+    "-DCATCH_ENABLE_WERROR=OFF"
   ] ++ lib.optionals (stdenv.hostPlatform.isDarwin && doCheck) [
     # test has a faulty path normalization technique that won't work in
     # our darwin build environment https://github.com/catchorg/Catch2/issues/1691
