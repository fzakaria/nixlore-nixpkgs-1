From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] emiluaPlugins.beast: add meta
Date: Fri, 28 Feb 2025 22:52:49 +0000
Message-ID: <385926.patch.f734b740fc74@nixpkgs.nixlore.dev>
In-Reply-To: <385926@nixpkgs.nixlore.dev>
References: <385926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385926/commits/f734b740fc7466f5646ffc860cbc4c9574c7c95e
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/emilua-plugins/beast/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/emilua-plugins/beast/default.nix b/pkgs/development/emilua-plugins/beast/default.nix
index bbab09fe2161..74a4222b28e2 100644
--- a/pkgs/development/emilua-plugins/beast/default.nix
+++ b/pkgs/development/emilua-plugins/beast/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   emilua,
   meson,
@@ -34,4 +35,15 @@ stdenv.mkDerivation (self: {
   ];
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "Emilua bindings to Boost.Beast (a WebSocket library)";
+    homepage = "https://gitlab.com/emilua/beast";
+    license = lib.licenses.boost;
+    maintainers = with lib.maintainers; [
+      manipuladordedados
+      lucasew
+    ];
+    platforms = lib.platforms.linux;
+  };
 })
