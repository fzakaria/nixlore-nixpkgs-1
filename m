From: "Jeffrey C. Ollie" <jeff@ocjtech.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blueprint-compiler: 0.14.0 -> 0.16.0
Date: Mon, 03 Mar 2025 23:03:56 +0000
Message-ID: <386862.patch.ce7d5bfeb7df@nixpkgs.nixlore.dev>
In-Reply-To: <386862@nixpkgs.nixlore.dev>
References: <386862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386862/commits/ce7d5bfeb7df3e910a97ca31a27b07544269eab4
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://gitlab.gnome.org/jwestman/blueprint-compiler/-/releases/v0.16.0
---
 pkgs/by-name/bl/blueprint-compiler/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blueprint-compiler/package.nix b/pkgs/by-name/bl/blueprint-compiler/package.nix
index e9b4230b6348..6ffd8a7337f6 100644
--- a/pkgs/by-name/bl/blueprint-compiler/package.nix
+++ b/pkgs/by-name/bl/blueprint-compiler/package.nix
@@ -13,16 +13,20 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "blueprint-compiler";
-  version = "0.14.0";
+  version = "0.16.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "jwestman";
     repo = "blueprint-compiler";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-pkbTxCN7LagIbOtpiUCkh40aHw6uRtalQVFa47waXjU=";
+    hash = "sha256-FnMQtqy+uejWn3tDeaj92h2x9TzyiK5KdlRm55ObgPg=";
   };
 
+  postPatch = ''
+    patchShebangs docs/collect-sections.py
+  '';
+
   nativeBuildInputs = [
     meson
     ninja
