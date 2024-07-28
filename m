From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] vscode-runner: do not use `pname` prefer repeating the value
Date: Sun, 28 Jul 2024 14:18:21 +0000
Message-ID: <330659.patch.89f8b2acf01c@nixpkgs.nixlore.dev>
In-Reply-To: <330659@nixpkgs.nixlore.dev>
References: <330659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330659/commits/89f8b2acf01cb406eb6058cdb82cb4fdb362de60
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscode-runner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-runner/package.nix b/pkgs/by-name/vs/vscode-runner/package.nix
index d9bb622ee807..db1f06080c0c 100644
--- a/pkgs/by-name/vs/vscode-runner/package.nix
+++ b/pkgs/by-name/vs/vscode-runner/package.nix
@@ -7,18 +7,18 @@
 }:
 
 let
-  pname = "vscode-runner";
   version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "Merrit";
-    repo = pname;
+    repo = "vscode-runner";
     rev = "v${version}";
     hash = "sha256-mDhwydAFlDcpbpmh+I2zjjuC+/5hmygFkpHSZGEpuLs=";
   };
 in
 buildDartApplication {
-  inherit pname version src;
+  pname = "vscode-runner";
+  inherit version src;
 
   vendorHash = "sha256-jS4jH00uxZIX81sZQIi+s42ofmXpD4/tPMRV2heaM2U=";
 
