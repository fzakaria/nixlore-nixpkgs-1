From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuclei: add patch for CVE-2024-40641
Date: Sun, 25 Aug 2024 11:06:58 +0000
Message-ID: <337225.patch.865e2ec619c5@nixpkgs.nixlore.dev>
In-Reply-To: <337225@nixpkgs.nixlore.dev>
References: <337225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337225/commits/865e2ec619c5a5feed5c0b5a5dc7b03038ea5411
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/nuclei/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/security/nuclei/default.nix b/pkgs/tools/security/nuclei/default.nix
index 20dd582b4fac..eba8a7f846c9 100644
--- a/pkgs/tools/security/nuclei/default.nix
+++ b/pkgs/tools/security/nuclei/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  fetchpatch,
 }:
 
 buildGoModule rec {
@@ -17,6 +18,14 @@ buildGoModule rec {
 
   vendorHash = "sha256-DGNjDKjFZ0EJPOJxC7nTCCts8pisomfe4eru2WAHHow=";
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2024-40641.patch";
+      url = "https://github.com/projectdiscovery/nuclei/commit/1c51a6bef6a5d9a5b9c4967e4984595ef4bb48cd.patch";
+      hash = "sha256-5yB37XIw7jUU80jHUCTtNHEOEw01CPyhB37eBleIe34=";
+    })
+  ];
+
   subPackages = [ "cmd/nuclei/" ];
 
   ldflags = [
