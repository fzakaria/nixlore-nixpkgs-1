From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vt-cli: 1.0.1 -> 1.1.1
Date: Sun, 08 Jun 2025 13:50:04 +0000
Message-ID: <415030.patch.433d74560220@nixpkgs.nixlore.dev>
In-Reply-To: <415030@nixpkgs.nixlore.dev>
References: <415030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415030/commits/433d74560220afeebfe092d07dbc5fcedff633f4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/VirusTotal/vt-cli/compare/refs/tags/1.0.1...refs/tags/1.1.1

Changelog: https://github.com/VirusTotal/vt-cli/releases/tag/1.1.1
---
 pkgs/by-name/vt/vt-cli/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/vt/vt-cli/package.nix b/pkgs/by-name/vt/vt-cli/package.nix
index e61b557d3e0e..8e8194aae02a 100644
--- a/pkgs/by-name/vt/vt-cli/package.nix
+++ b/pkgs/by-name/vt/vt-cli/package.nix
@@ -4,31 +4,29 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "vt-cli";
-  version = "1.0.1";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "VirusTotal";
     repo = "vt-cli";
-    tag = version;
-    hash = "sha256-NB5eo+6IwIxhQX1lwJzPOZ0pSeFVo7LYIEEmDqE4A7Y=";
+    tag = finalAttrs.version;
+    hash = "sha256-zeJGXJ1l+Vl/0IT/LVSOuSodnejFukCPIkrg4suKQsk=";
   };
 
   vendorHash = "sha256-s90a35fFHO8Tt7Zjf9bk1VVD2xhG1g4rKmtIuMl0bMQ=";
 
-  ldflags = [
-    "-X github.com/VirusTotal/vt-cli/cmd.Version=${version}"
-  ];
+  ldflags = [ "-X github.com/VirusTotal/vt-cli/cmd.Version=${finalAttrs.version}" ];
 
   subPackages = [ "vt" ];
 
   meta = {
     description = "VirusTotal Command Line Interface";
     homepage = "https://github.com/VirusTotal/vt-cli";
-    changelog = "https://github.com/VirusTotal/vt-cli/releases/tag/${version}";
+    changelog = "https://github.com/VirusTotal/vt-cli/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     mainProgram = "vt";
     maintainers = with lib.maintainers; [ dit7ya ];
   };
-}
+})
