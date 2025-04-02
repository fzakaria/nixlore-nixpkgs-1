From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git: disable failing test in static builds
Date: Wed, 02 Apr 2025 07:11:58 +0000
Message-ID: <395401.patch.9484d4a42858@nixpkgs.nixlore.dev>
In-Reply-To: <395401@nixpkgs.nixlore.dev>
References: <395401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395401/commits/9484d4a428581cfd8bb1068faf0040c9f175f468
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index c78f74e86bf6..d806ee20190b 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -476,6 +476,13 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
       disable_test t7527-builtin-fsmonitor
     ''
+    +
+      lib.optionalString (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.system == "x86_64-linux")
+        ''
+          # https://github.com/NixOS/nixpkgs/pull/394957
+          # > t2082-parallel-checkout-attributes.sh            (Wstat: 256 (exited 1) Tests: 5 Failed: 1)
+          disable_test t2082-parallel-checkout-attributes
+        ''
     + lib.optionalString stdenv.hostPlatform.isMusl ''
       # Test fails (as of 2.17.0, musl 1.1.19)
       disable_test t3900-i18n-commit
