From: "Kalle Fagerberg" <kalle.fagerberg@riskident.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-klock: 0.7.0 -> 0.7.2
Date: Mon, 11 Nov 2024 11:53:09 +0000
Message-ID: <355184.patch.fa0ba6f156e4@nixpkgs.nixlore.dev>
In-Reply-To: <355184@nixpkgs.nixlore.dev>
References: <355184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355184/commits/fa0ba6f156e4e24f2773bac3210949e4d9b8176b
X-GitHub-Login: applejag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/applejag/kubectl-klock/releases/tag/v0.7.1
https://github.com/applejag/kubectl-klock/releases/tag/v0.7.2
---
 pkgs/by-name/ku/kubectl-klock/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl-klock/package.nix b/pkgs/by-name/ku/kubectl-klock/package.nix
index f04f5034fb82..60d13317d661 100644
--- a/pkgs/by-name/ku/kubectl-klock/package.nix
+++ b/pkgs/by-name/ku/kubectl-klock/package.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "kubectl-klock";
-  version = "0.7.0";
+  version = "0.7.2";
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -10,20 +10,20 @@ buildGoModule rec {
     owner = "applejag";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-MmsHxB15gCz2W2QLC6E7Ao+9iLyVaYJatUgPcMuL79M=";
+    hash = "sha256-S7cpVRVboLkU+GgvwozJmfFAO29tKpPlk+r9mbVLxF8=";
   };
 
-  vendorHash = "sha256-lhawUcjB2EULpAFjBM4tdmDo08za2DfyZUvEPo4+LXE=";
+  vendorHash = "sha256-xz1I79FklKNpWdoQdzpXYAnKM+7FJcGn04lKH2E9A50=";
 
   postInstall = ''
     makeWrapper $out/bin/kubectl-klock $out/bin/kubectl_complete-klock --add-flags __complete
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Kubectl plugin to render watch output in a more readable fashion";
     homepage = "https://github.com/applejag/kubectl-klock";
     changelog = "https://github.com/applejag/kubectl-klock/releases/tag/v${version}";
-    license = licenses.gpl3Plus;
-    maintainers = [ maintainers.scm2342 ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ scm2342 applejag ];
   };
 }
