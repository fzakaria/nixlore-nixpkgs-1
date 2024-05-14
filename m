From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pillow-heif: disable av1 tests on aarch64-darwin
Date: Tue, 14 May 2024 10:44:46 +0000
Message-ID: <311623.patch.15906de374b6@nixpkgs.nixlore.dev>
In-Reply-To: <311623@nixpkgs.nixlore.dev>
References: <311623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311623/commits/15906de374b6b9cd3bac0c2a7f5c7effcb95bac1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pillow-heif/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/pillow-heif/default.nix b/pkgs/development/python-modules/pillow-heif/default.nix
index d91408fc864d..9d22bd31a3b3 100644
--- a/pkgs/development/python-modules/pillow-heif/default.nix
+++ b/pkgs/development/python-modules/pillow-heif/default.nix
@@ -79,6 +79,12 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  preCheck = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
+    # AVIF tests trigger SIGILL
+    # https://github.com/bigcat88/pillow_heif/issues/241
+    export PH_TESTS_NO_AVIF_DEC=1
+  '';
+
   disabledTests = [
     # Time based
     "test_decode_threads"
@@ -95,6 +101,9 @@ buildPythonPackage rec {
     "test_premultiplied_alpha"
     "test_hdr_save"
     "test_I_color_modes_to_10_12_bit"
+  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
+    # requires AV1 support enabled for tests
+    "test_pillow_register_avif_plugin"
   ];
 
   meta = {
