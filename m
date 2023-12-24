From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] slade: fix GLib-GIO-ERROR Prevent crash when opening a file or directory.
Date: Sun, 24 Dec 2023 23:13:58 +0000
Message-ID: <276565.patch.ec1754f86b48@nixpkgs.nixlore.dev>
In-Reply-To: <276565@nixpkgs.nixlore.dev>
References: <276565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276565/commits/ec1754f86b482f94671992852731b8eee34e5b6c
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/doom-ports/slade/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/doom-ports/slade/default.nix b/pkgs/games/doom-ports/slade/default.nix
index f55a778cbe3b..42a8c2485174 100644
--- a/pkgs/games/doom-ports/slade/default.nix
+++ b/pkgs/games/doom-ports/slade/default.nix
@@ -15,6 +15,7 @@
 , glew
 , lua
 , mpg123
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -38,6 +39,7 @@ stdenv.mkDerivation rec {
     pkg-config
     which
     zip
+    wrapGAppsHook
   ];
 
   buildInputs = [
