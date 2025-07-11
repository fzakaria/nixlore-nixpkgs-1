From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pillow-heif: 0.22.0 -> 1.1.0
Date: Fri, 11 Jul 2025 22:22:32 +0000
Message-ID: <424448.patch.e34ae363034e@nixpkgs.nixlore.dev>
In-Reply-To: <424448@nixpkgs.nixlore.dev>
References: <424448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424448/commits/e34ae363034e38dba69743a3cea1f5f7e7a3ed92
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pillow-heif/default.nix         | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pillow-heif/default.nix b/pkgs/development/python-modules/pillow-heif/default.nix
index 55114a3c6672..1b8c62a22956 100644
--- a/pkgs/development/python-modules/pillow-heif/default.nix
+++ b/pkgs/development/python-modules/pillow-heif/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "pillow-heif";
-  version = "0.22.0";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bigcat88";
     repo = "pillow_heif";
     tag = "v${version}";
-    hash = "sha256-xof6lFb0DhmWVmYuBNslcGZs82NRkcgZgt+SX9gsrBY=";
+    hash = "sha256-CY//orCEKBfgHF7lTTSMenDsvf9NOQo8iiQS3p9NMH8=";
   };
 
   postPatch = ''
@@ -74,17 +74,9 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  preCheck = ''
-    # https://github.com/bigcat88/pillow_heif/issues/325
-    rm tests/images/heif_other/L_xmp_latin1.heic
-    rm tests/images/heif/L_xmp.heif
-  '';
-
   disabledTests = [
-    # Time based
+    # Time sensitive speed test, not reproducible
     "test_decode_threads"
-    # Missing EXIF info on WEBP-AVIF variant
-    "test_exif_from_pillow"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # https://github.com/bigcat88/pillow_heif/issues/89
