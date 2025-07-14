From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma5Packages.kimageformats: temporarily disable libavif support
Date: Mon, 14 Jul 2025 07:34:28 +0000
Message-ID: <425017.patch.e084a24b594f@nixpkgs.nixlore.dev>
In-Reply-To: <425017@nixpkgs.nixlore.dev>
References: <425017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425017/commits/e084a24b594fa6b947ea4ba5ca46668788ef4eda
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See commit 2c91b7b6b8e for version 6.*
---
 pkgs/development/libraries/kde-frameworks/kimageformats.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kde-frameworks/kimageformats.nix b/pkgs/development/libraries/kde-frameworks/kimageformats.nix
index bc1b86099939..763e866a1c51 100644
--- a/pkgs/development/libraries/kde-frameworks/kimageformats.nix
+++ b/pkgs/development/libraries/kde-frameworks/kimageformats.nix
@@ -23,7 +23,8 @@ mkDerivation {
   buildInputs = [
     karchive
     openexr
-    libavif
+    # FIXME: cmake files are broken, disabled for now
+    # libavif
     libheif
     libjxl
     libraw
