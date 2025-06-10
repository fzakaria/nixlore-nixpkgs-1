From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libe57format: Disable LTO to fix linker error in downstream builds that use `.a` file.
Date: Tue, 10 Jun 2025 16:26:25 +0000
Message-ID: <415624.patch.d6caa240cc11@nixpkgs.nixlore.dev>
In-Reply-To: <415624@nixpkgs.nixlore.dev>
References: <415624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415624/commits/d6caa240cc11f34686fcb0b38736b0cd90215150
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/asmaloney/libE57Format/pull/313#issuecomment-2907797367

(cherry picked from commit 51b9d7ebc86018d1372fdd87eb3e278f14a90154)
---
 pkgs/by-name/li/libe57format/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libe57format/package.nix b/pkgs/by-name/li/libe57format/package.nix
index bf391abd82d8..e442fa7a9056 100644
--- a/pkgs/by-name/li/libe57format/package.nix
+++ b/pkgs/by-name/li/libe57format/package.nix
@@ -51,6 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    # Without this, LTO will be enabled, which seems to cause
+    # errors when consumers try to link the `.a` file, see:
+    #     https://github.com/asmaloney/libE57Format/pull/313#issuecomment-2907797367
+    "-DE57_RELEASE_LTO=OFF"
     # See https://github.com/asmaloney/libE57Format/blob/9372bdea8db2cc0c032a08f6d655a53833d484b8/test/README.md
     (
       if finalAttrs.finalPackage.doCheck then
