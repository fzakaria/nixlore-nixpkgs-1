From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate.libmatekbd: Compile gsettings schemas
Date: Wed, 31 Jul 2024 15:02:57 +0000
Message-ID: <331317.patch.3f21a8884e7a@nixpkgs.nixlore.dev>
In-Reply-To: <331317@nixpkgs.nixlore.dev>
References: <331317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331317/commits/3f21a8884e7ae5e04b09cfb6481f51bfc99ffcdb
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes 649a482d94546489cc0481431df33a12be53e82c.
---
 pkgs/desktops/mate/libmatekbd/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/mate/libmatekbd/default.nix b/pkgs/desktops/mate/libmatekbd/default.nix
index d4cfa99bf74b..c94fcc29bc6f 100644
--- a/pkgs/desktops/mate/libmatekbd/default.nix
+++ b/pkgs/desktops/mate/libmatekbd/default.nix
@@ -41,6 +41,10 @@ stdenv.mkDerivation rec {
     libxklavier
   ];
 
+  postInstall = ''
+    glib-compile-schemas $out/share/glib-2.0/schemas
+  '';
+
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
     odd-unstable = true;
