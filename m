From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/31] linuxwave: move zig pin to top-level
Date: Sat, 27 Apr 2024 17:22:55 +0000
Message-ID: <307268.patch.46b6b9cb6776@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268/commits/46b6b9cb67762369d71226805e4aef0414c4da13
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/linuxwave/default.nix | 6 +++---
 pkgs/top-level/all-packages.nix        | 4 +++-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/audio/linuxwave/default.nix b/pkgs/tools/audio/linuxwave/default.nix
index 4d86b31c854e..a86297347b23 100644
--- a/pkgs/tools/audio/linuxwave/default.nix
+++ b/pkgs/tools/audio/linuxwave/default.nix
@@ -2,7 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , installShellFiles
-, zig_0_10
+, zig
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
-    zig_0_10.hook
+    zig.hook
   ];
 
   postInstall = ''
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/orhun/linuxwave/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ figsoda ];
-    inherit (zig_0_10.meta) platforms;
+    inherit (zig.meta) platforms;
     mainProgram = "linuxwave";
   };
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 250b89eab137..d759a6349d2e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9762,7 +9762,9 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  linuxwave = callPackage ../tools/audio/linuxwave { };
+  linuxwave = callPackage ../tools/audio/linuxwave {
+    zig = zig_0_10;
+  };
 
   lksctp-tools = callPackage ../os-specific/linux/lksctp-tools { };
 
