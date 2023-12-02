From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/40] rmlint: depend on elfutils instead of unmaintained libelf
Date: Sat, 02 Dec 2023 01:52:06 +0000
Message-ID: <271568.patch.5e41a3da4a74@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/5e41a3da4a7487b91acbfefc6908483ecd8df500
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See nixos/nixpkgs#271473
---
 pkgs/tools/misc/rmlint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/rmlint/default.nix b/pkgs/tools/misc/rmlint/default.nix
index 502761dc9426..8ef30919dfc3 100644
--- a/pkgs/tools/misc/rmlint/default.nix
+++ b/pkgs/tools/misc/rmlint/default.nix
@@ -5,7 +5,7 @@
 , gobject-introspection
 , gtksourceview3
 , json-glib
-, libelf
+, elfutils
 , makeWrapper
 , pango
 , pkg-config
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     glib
     json-glib
-    libelf
+    elfutils
     util-linux
   ] ++ lib.optionals withGui [
     cairo
