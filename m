From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] emilua: add update script
Date: Thu, 05 Sep 2024 20:24:27 +0000
Message-ID: <339898.patch.5718c4382a26@nixpkgs.nixlore.dev>
In-Reply-To: <339898@nixpkgs.nixlore.dev>
References: <339898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339898/commits/5718c4382a26e0b0cdb51a289dbc42c1be626ef9
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/interpreters/emilua/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index fce2787224be..6baa1a5d9c6b 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -22,6 +22,7 @@
   cmake,
   asciidoctor,
   makeWrapper,
+  gitUpdater
 }:
 
 let
@@ -106,6 +107,8 @@ stdenv.mkDerivation rec {
     "--no-suite" "libpsx"
   ];
 
+  passthru.updateScript = gitUpdater {rev-prefix = "v";};
+
   meta = with lib; {
     description = "Lua execution engine";
     mainProgram = "emilua";
