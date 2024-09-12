From: "Scott Edlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cntb: 1.4.8 -> 1.4.12
Date: Thu, 12 Sep 2024 21:46:02 +0000
Message-ID: <341455.patch.952d7df73097@nixpkgs.nixlore.dev>
In-Reply-To: <341455@nixpkgs.nixlore.dev>
References: <341455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341455/commits/952d7df7309730ac2dd1b1bf89b688ecadb1f2e5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4fe6d22a940e3ff4fc2ae60bc6044676a6ae68db)
---
 pkgs/by-name/cn/cntb/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cn/cntb/package.nix b/pkgs/by-name/cn/cntb/package.nix
index 24b319308919..c54695abf703 100644
--- a/pkgs/by-name/cn/cntb/package.nix
+++ b/pkgs/by-name/cn/cntb/package.nix
@@ -3,18 +3,24 @@
 , fetchFromGitHub
 }: buildGoModule rec {
   pname = "cntb";
-  version = "1.4.8";
+  version = "1.4.12";
 
   src = fetchFromGitHub {
     owner = "contabo";
     repo = "cntb";
-    rev = version;
-    hash = "sha256-Cj1PO82JeztThFAHR4/8UyqKrodgxBqVDMDsun3iGDo=";
+    rev = "v${version}";
+    hash = "sha256-clDIrZdvEy4oO0ZvqDNLJbr4Ij8D5dcyZPxey6zLV6Q=";
   };
 
   subPackages = [ "." ];
 
-  vendorHash = "sha256-4PhLUUtlnRh2dKkeVD7rZDDVP0eTDVAohvLLftQxQyE=";
+  vendorHash = "sha256-IBDVHQe6OOGQ27G7uXKRtavy4tnCvIbL07j969/E9Vg=";
+
+  ldflags = [
+    "-X contabo.com/cli/cntb/cmd.version=${src.rev}"
+    "-X contabo.com/cli/cntb/cmd.commit=${src.rev}"
+    "-X contabo.com/cli/cntb/cmd.date=1970-01-01T00:00:00Z"
+  ];
 
   meta = with lib; {
     description = "CLI tool for managing your products from Contabo like VPS and VDS";
