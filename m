From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mactop: 0.1.9 -> 0.2.3
Date: Fri, 03 Jan 2025 06:05:57 +0000
Message-ID: <370511.patch.29f117d90a44@nixpkgs.nixlore.dev>
In-Reply-To: <370511@nixpkgs.nixlore.dev>
References: <370511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370511/commits/29f117d90a44811134d6450a73884bfb598480d4
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/context-labs/mactop/compare/refs/tags/v0.1.9...v0.2.3

Changelog: https://github.com/context-labs/mactop/releases/tag/v0.2.3
---
 pkgs/by-name/ma/mactop/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/mactop/package.nix b/pkgs/by-name/ma/mactop/package.nix
index 660e642a33f6..54025548a0d4 100644
--- a/pkgs/by-name/ma/mactop/package.nix
+++ b/pkgs/by-name/ma/mactop/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "mactop";
-  version = "0.1.9";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "context-labs";
     repo = "mactop";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-r9je+oeedQJsFBWWbOUcUls/EX0JZveUkmsXXtC8O0Q=";
+    tag = "v${version}";
+    hash = "sha256-xWUCOmNwhxmutY7G+FmxT7mabexuBIcgFzX++zsdnN4=";
   };
 
-  vendorHash = "sha256-/KecVx4Gp776t8gFSO29E1q9v29nwrKIWZYCpj7IlSo=";
+  vendorHash = "sha256-BFvd1jJzGYsI2E6BdFy+BwHOAy7VgblcByV/oRCKORs=";
 
   ldflags = [
     "-s"
@@ -25,7 +25,7 @@ buildGoModule rec {
   meta = {
     description = "Terminal-based monitoring tool 'top' designed to display real-time metrics for Apple Silicon chips";
     homepage = "https://github.com/context-labs/mactop";
-    changelog = "https://github.com/context-labs/mactop/releases/tag/${lib.removePrefix "refs/tags/" src.rev}";
+    changelog = "https://github.com/context-labs/mactop/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ natsukium ];
     mainProgram = "mactop";
