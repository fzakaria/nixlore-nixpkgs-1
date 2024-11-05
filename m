From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lndinit: 0.1.5-beta -> 0.1.22-beta
Date: Tue, 05 Nov 2024 13:23:02 +0000
Message-ID: <353825.patch.cd11f9b61267@nixpkgs.nixlore.dev>
In-Reply-To: <353825@nixpkgs.nixlore.dev>
References: <353825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353825/commits/cd11f9b61267c5d50ecf75e17007788f8bd3d91f
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/blockchains/lndinit/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/blockchains/lndinit/default.nix b/pkgs/applications/blockchains/lndinit/default.nix
index 839d3402acc4..183465512d6f 100644
--- a/pkgs/applications/blockchains/lndinit/default.nix
+++ b/pkgs/applications/blockchains/lndinit/default.nix
@@ -5,24 +5,24 @@
 }:
 buildGoModule rec {
   pname = "lndinit";
-  version = "0.1.5-beta";
+  version = "0.1.22-beta";
 
   src = fetchFromGitHub {
     owner = "lightninglabs";
-    repo = pname;
+    repo = "lndinit";
     rev = "v${version}";
-    hash = "sha256-7ibjDIDKP1ASvCWiF03aLCR6RXqLxmdkR5UZoU3dneA=";
+    hash = "sha256-KXCObRUhXTEeb48hnQYrnb55g+nJomr52IIVpFDn+nY=";
   };
 
-  vendorHash = "sha256-2AHU5/XSDJAEvAg7LmGxCmrJ/oS84fNF3mXigKFDsb4=";
+  vendorHash = "sha256-peyLhDEH9DKHAQfxVCvv92DErHjidA3DSjpN357Px6M=";
 
-  subPackages = ["."];
+  subPackages = [ "." ];
 
-  meta = with lib; {
+  meta = {
     description = "Wallet initializer utility for lnd";
     homepage = "https://github.com/lightninglabs/lndinit";
     mainProgram = "lndinit";
-    license = licenses.mit;
-    maintainers = with maintainers; [aldoborrero];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aldoborrero ];
   };
 }
