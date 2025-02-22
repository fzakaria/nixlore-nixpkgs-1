From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libpinyin: refactor
Date: Sat, 22 Feb 2025 03:38:36 +0000
Message-ID: <384138.patch.09b101f7ab33@nixpkgs.nixlore.dev>
In-Reply-To: <384138@nixpkgs.nixlore.dev>
References: <384138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384138/commits/09b101f7ab3389175a116b1230e3396713ec8808
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpinyin/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libpinyin/package.nix b/pkgs/by-name/li/libpinyin/package.nix
index 9df54306930b..16a553146144 100644
--- a/pkgs/by-name/li/libpinyin/package.nix
+++ b/pkgs/by-name/li/libpinyin/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "libpinyin";
     repo = "libpinyin";
-    rev = version;
+    tag = version;
     hash = "sha256-3+CBbjCaY0Ubyphf0uCfYvF2rtc9fF1eEAM1doonjHg=";
   };
 
@@ -42,14 +42,14 @@ stdenv.mkDerivation rec {
     db
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Library for intelligent sentence-based Chinese pinyin input method";
     homepage = "https://github.com/libpinyin/libpinyin";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
       linsui
       ericsagnes
     ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 }
