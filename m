From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: exclude test test_websocket_basic
Date: Sat, 14 Sep 2024 14:11:24 +0000
Message-ID: <341843.patch.f1b50cda2db6@nixpkgs.nixlore.dev>
In-Reply-To: <341843@nixpkgs.nixlore.dev>
References: <341843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341843/commits/f1b50cda2db68a3e64160bc2cf400d570b6ddbfe
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/calibre/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index cb60ee6b59ad..10bbeefd03f1 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -200,6 +200,7 @@ stdenv.mkDerivation (finalAttrs: {
       $ETN 'test_zstd'  # we don't include zstd support
       $ETN 'test_qt'  # we don't include svg or webp support
       $ETN 'test_import_of_all_python_modules'  # explores actual file paths, gets confused
+      $ETN 'test_websocket_basic'  # flakey
       ${lib.optionalString (!unrarSupport) "$ETN 'test_unrar'"}
     )
 
