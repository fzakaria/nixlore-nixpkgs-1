From: "Alex Lov" <alex@alexlov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terrascan: fix build parameters
Date: Fri, 21 Mar 2025 15:04:48 +0000
Message-ID: <391883.patch.5aab2392db11@nixpkgs.nixlore.dev>
In-Reply-To: <391883@nixpkgs.nixlore.dev>
References: <391883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391883/commits/5aab2392db11ea4329572e7ff4a401e4f43b1e53
X-GitHub-Login: AlexLov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass custom ldflag to fix issue related to protobuf
See https://github.com/tenable/terrascan/issues/1702
---
 pkgs/by-name/te/terrascan/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/te/terrascan/package.nix b/pkgs/by-name/te/terrascan/package.nix
index 28d18447028f..cc7d29033348 100644
--- a/pkgs/by-name/te/terrascan/package.nix
+++ b/pkgs/by-name/te/terrascan/package.nix
@@ -17,6 +17,11 @@ buildGoModule rec {
 
   vendorHash = "sha256-yQien8v7Ru+JWLou9QfyKZAR2ENMHO2aF2vzuWyQcjY=";
 
+  ldflags = [
+    # Fix protobuf errors https://github.com/tenable/terrascan/pull/1703/files
+    "-X google.golang.org/protobuf/reflect/protoregistry.conflictPolicy=ignore"
+  ];
+
   # Tests want to download a vulnerable Terraform project
   doCheck = false;
 
