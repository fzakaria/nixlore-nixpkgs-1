From: "test" <lunaticare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] fix
Date: Sat, 14 Dec 2024 17:34:19 +0000
Message-ID: <365221.patch.ca3536d8f5ff@nixpkgs.nixlore.dev>
In-Reply-To: <365221@nixpkgs.nixlore.dev>
References: <365221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365221/commits/ca3536d8f5ff3386958e8e0f199acac80c22e998
X-GitHub-Login: lunaticare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnupg_2_5/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gn/gnupg_2_5/package.nix b/pkgs/by-name/gn/gnupg_2_5/package.nix
index 1a4e02e550c9..0f377892bf5f 100644
--- a/pkgs/by-name/gn/gnupg_2_5/package.nix
+++ b/pkgs/by-name/gn/gnupg_2_5/package.nix
@@ -11,7 +11,6 @@ let
   libassuan = libassuan_3;
   pinentry =
     if stdenv.hostPlatform.isDarwin then pinentry_mac else pinentry-gtk2;
-  oldPath = "../../../tools/security/gnupg";
 in stdenv.mkDerivation rec {
   pname = "gnupg";
   version = "2.5.2";
@@ -37,11 +36,11 @@ in stdenv.mkDerivation rec {
     ] ++ lib.optionals withTpm2Tss [ tpm2-tss ];
 
   patches = [
-    "${oldPath}/fix-libusb-include-path.patch"
-    "${oldPath}/tests-add-test-cases-for-import-without-uid.patch"
-    "${oldPath}/accept-subkeys-with-a-good-revocation-but-no-self-sig.patch"
-    "${oldPath}/24-allow-import-of-previously-known-keys-even-without-UI.patch"
-    "${oldPath}/24-revert-rfc4880bis-defaults.patch"
+    ../../../tools/security/gnupg/fix-libusb-include-path.patch
+    ../../../tools/security/gnupg/tests-add-test-cases-for-import-without-uid.patch
+    ../../../tools/security/gnupg/accept-subkeys-with-a-good-revocation-but-no-self-sig.patch
+    ../../../tools/security/gnupg/24-allow-import-of-previously-known-keys-even-without-UI.patch
+    ../../../tools/security/gnupg/24-revert-rfc4880bis-defaults.patch
   ];
 
   postPatch = ''
