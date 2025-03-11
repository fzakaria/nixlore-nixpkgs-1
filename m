From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopls: build modernize and gofix binaries
Date: Tue, 11 Mar 2025 14:26:29 +0000
Message-ID: <388985.patch.06d139683389@nixpkgs.nixlore.dev>
In-Reply-To: <388985@nixpkgs.nixlore.dev>
References: <388985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388985/commits/06d139683389706982cc8288d8627b5668dc3938
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/go/gopls/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gopls/package.nix b/pkgs/by-name/go/gopls/package.nix
index 14c2a3b25247..d354a3e68ec6 100644
--- a/pkgs/by-name/go/gopls/package.nix
+++ b/pkgs/by-name/go/gopls/package.nix
@@ -23,8 +23,12 @@ buildGoModule rec {
 
   doCheck = false;
 
-  # Only build gopls, and not the integration tests or documentation generator.
-  subPackages = [ "." ];
+  # Only build gopls, gofix, modernize, and not the integration tests or documentation generator.
+  subPackages = [
+    "."
+    "internal/analysis/gofix/cmd/gofix"
+    "internal/analysis/modernize/cmd/modernize"
+  ];
 
   meta = with lib; {
     description = "Official language server for the Go language";
