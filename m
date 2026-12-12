From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fcitx5-table-extra: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:42:43 +0000
Message-ID: <601195.patch.73c6081442e1@nixpkgs.nixlore.dev>
In-Reply-To: <601195@nixpkgs.nixlore.dev>
References: <601195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601195/commits/73c6081442e174862095d86e2ae04b07471edd56
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-table-extra/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-table-extra/package.nix b/pkgs/by-name/fc/fcitx5-table-extra/package.nix
index 476e8e455920..24606dec443a 100644
--- a/pkgs/by-name/fc/fcitx5-table-extra/package.nix
+++ b/pkgs/by-name/fc/fcitx5-table-extra/package.nix
@@ -22,17 +22,21 @@ stdenv.mkDerivation rec {
     hash = "sha256-xEWLzLzhsK+nuHJ+qDs5AENqMMV2IyyHA/giQTmQgro=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
-    kdePackages.extra-cmake-modules
     gettext
-    libime
-    fcitx5
+    libime # libime_tabledict
   ];
 
   buildInputs = [
+    kdePackages.extra-cmake-modules
     boost
+    libime
+    fcitx5
   ];
 
   meta = {
