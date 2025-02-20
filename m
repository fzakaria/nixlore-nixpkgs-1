From: "Albin Parou" <albin.parou@exoscale.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exoscale-cli: 1.77.2 -> 1.83.1
Date: Thu, 20 Feb 2025 12:55:27 +0000
Message-ID: <383646.patch.3bc1d33e81f8@nixpkgs.nixlore.dev>
In-Reply-To: <383646@nixpkgs.nixlore.dev>
References: <383646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383646/commits/3bc1d33e81f8525d3bc3fa6992528d72d41bda90
X-GitHub-Login: Fumesover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exoscale-cli/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exoscale-cli/package.nix b/pkgs/by-name/ex/exoscale-cli/package.nix
index 1e9c164751fd..06d4d9ab6e16 100644
--- a/pkgs/by-name/ex/exoscale-cli/package.nix
+++ b/pkgs/by-name/ex/exoscale-cli/package.nix
@@ -7,19 +7,21 @@
 
 buildGoModule rec {
   pname = "exoscale-cli";
-  version = "1.77.2";
+  version = "1.83.1";
 
   src = fetchFromGitHub {
     owner = "exoscale";
     repo = "cli";
     rev = "v${version}";
-    sha256 = "sha256-hVuQBdmVBEwioNYHPUneF5Ink12Lh5cdS7UU2hd6SXs=";
+    sha256 = "sha256-gs6fLczd4BhiiwXPAFICSwPtDOQGsPZf7KVL3K+782s=";
   };
 
   vendorHash = null;
 
   nativeBuildInputs = [ installShellFiles ];
 
+  excludedPackages = [ "internal/integ" ];
+
   ldflags = [
     "-s"
     "-w"
