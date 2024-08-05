From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] Get openmesh xnode admin and core packages wired in. Commented out for now as they don't build yet.
Date: Mon, 05 Aug 2024 04:06:49 +0000
Message-ID: <332392.patch.ad0c93b73266@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/ad0c93b7326684deab7c8c23cc95e7b754b449d6
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 packages/iso.nix                   | 13 +++----
 packages/netboot.nix               |  2 +
 packages/openmesh-core/default.nix | 61 +++++++++++++-----------------
 packages/xnode-admin/default.nix   |  7 ++--
 4 files changed, 37 insertions(+), 46 deletions(-)

diff --git a/packages/iso.nix b/packages/iso.nix
index 233e2b00f456..8e45b1717b0a 100644
--- a/packages/iso.nix
+++ b/packages/iso.nix
@@ -1,4 +1,4 @@
-{ inputs, sshPubKey ? "", ... }@flakeContext:
+{ inputs, ... }@flakeContext:
 let
   isoModule = { config, lib, pkgs, ... }: {
     config = {
@@ -14,11 +14,6 @@ let
         getty = {
           greetingLine = ''<<< Welcome to Openmesh Xnode/OS ${config.system.nixos.label} (\m) - \l >>>'';
         };
-        openssh = {
-          enable = true;
-          settings.PasswordAuthentication = false;
-          settings.KbdInteractiveAuthentication = false;
-        };
       };
       boot = {
         loader = {
@@ -36,7 +31,10 @@ let
       };
       environment = {
         systemPackages = with pkgs; [
-          prometheus grafana 
+          prometheus
+          grafana
+#          (callPackage ./xnode-admin {})
+#          (callPackage ./openmesh-core {})
         ];
       };
       networking = {
@@ -47,7 +45,6 @@ let
           "xnode" = {
             isNormalUser = true;
             password = "xnode";
-            openssh.authorizedKeys.keys = [ sshPubKey ]; # Inject a key from environment or through --args
           };
         };
       };
diff --git a/packages/netboot.nix b/packages/netboot.nix
index a1b23e6ff0e8..408b76846e62 100644
--- a/packages/netboot.nix
+++ b/packages/netboot.nix
@@ -18,6 +18,8 @@ let
       environment = {
         systemPackages = [
           pkgs.nyancat
+#          (pkgs.callPackage ./xnode-admin {})
+#          (pkgs.callPackage ./openmesh-core {})
         ];
       };
       networking = {
diff --git a/packages/openmesh-core/default.nix b/packages/openmesh-core/default.nix
index 2ee52611c144..3bddcfd2b94c 100644
--- a/packages/openmesh-core/default.nix
+++ b/packages/openmesh-core/default.nix
@@ -1,46 +1,39 @@
 { 
-  pkgs ? import <nixpkgs> { system = builtins.currentSystem; }
+  pkgs
 , lib ? pkgs.lib
 , stdenv ? pkgs.stdenv
-, buildGoModule ? pkgs.buildGoModule
-, fetchFromGithub ? pkgs.fetchFromGitHub
 }:
 
-let
-  bins = [ 
-    "core"
-  ];
+pkgs.buildGoModule rec {
+  pname = "openmesh-core";
+  version = "0.0.0";
 
-  in buildGoModule rec {
-    pname = "openmesh-core";
-    version = "0.0.0";
-
-    src = fetchFromGitHub {
-      owner = "Openmesh-Network";
-      repo = "core";
-      rev = "55a5e37ef2b750b1b775aff3200c3fc001b163a8";
-      sha256 = "1wjmpjrvv4k0c8pjgyacyr1gfr08q1ff1m1hcmnm35z2akz7n5rx"; # Unfinished commit
-    };
+  src = pkgs.fetchFromGitHub {
+    owner = "Openmesh-Network";
+    repo = "core";
+    rev = "55a5e37ef2b750b1b775aff3200c3fc001b163a8";
+    sha256 = "1wjmpjrvv4k0c8pjgyacyr1gfr08q1ff1m1hcmnm35z2akz7n5rx"; # Unfinished commit
+  };
     
-    #vendorHash = lib.fakeHash;
-    vendorHash = "sha256-DlbPQgYo/pjTAbI1Fxi7atPxRUtWu5rF2tRtCP/XYTs=";
-    doCheck = false;
-    outputs = [ "out" ] ++ bins;
+  #vendorHash = lib.fakeHash;
+  vendorHash = "sha256-DlbPQgYo/pjTAbI1Fxi7atPxRUtWu5rF2tRtCP/XYTs=";
+  doCheck = false;
+  outputs = [ "out" "core" ];
 
     # Move binaries to separate outputs and symlink them back to $out
-    postInstall = lib.concatStringsSep "\n" (
-      builtins.map (bin: "mkdir -p \$${bin}/bin && mv $out/bin/${bin} \$${bin}/bin/ && ln -s \$${bin}/bin/${bin} $out/bin/ && 
-      cp -r cbft-home $out/bin/cbft-home && cp config.yml $out/bin/config.yml && [cometbft init cmd]"
-      ) bins
-    );
+  postInstall = lib.concatStringsSep "\n" (
+    builtins.map (bin: "mkdir -p \$${bin}/bin && mv $out/bin/${bin} \$${bin}/bin/ && ln -s \$${bin}/bin/${bin} $out/bin/ && 
+    cp -r cbft-home $out/bin/cbft-home && cp config.yml $out/bin/config.yml && [cometbft init cmd]"
+    ) [ "core" ]
+  );
 
 
-    tags = [ "xnode" "openmesh" ];
+  tags = [ "xnode" "openmesh" ];
 
-    meta = with lib; {
-      homepage = "https://openmesh.network/";
-      description = "Implementation of an Openmesh Network node";
-      license = with licenses; [ asl20 ];
-      maintainers = with maintainers; [ harrys522 ];
-    };
-  }
\ No newline at end of file
+  meta = with lib; {
+    homepage = "https://openmesh.network/";
+    description = "Implementation of an Openmesh Network node";
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ harrys522 ];
+  };
+}
diff --git a/packages/xnode-admin/default.nix b/packages/xnode-admin/default.nix
index 585fbff535c1..a948994ce7bd 100644
--- a/packages/xnode-admin/default.nix
+++ b/packages/xnode-admin/default.nix
@@ -1,4 +1,4 @@
-{ pkgs ? import <nixpkgs> { system = builtins.currentSystem; }
+{ pkgs
 , lib ? pkgs.lib
 , stdenv ? pkgs.stdenv
 , python3Packages ? pkgs.python3Packages
@@ -14,9 +14,8 @@ python3Packages.buildPythonPackage rec {
     owner = "Openmesh-Network";
     repo = pname;
     rev = "572ef943713fda0ef7a90f59b43980b7307f2b15";
-    sha256 = "18bhc64yyrcmbb6fblg1b6a6nmmy01hyalnphl01jawki83mrfbi";
+    sha256 = "u6zZKe+E9QgbcJfAJzrCakLsny8tb+b54mIpozRx0Vc=";
   };
-
   nativeBuildInputs = [
     pkgs.python311Packages.hatchling
   ];
@@ -31,4 +30,4 @@ python3Packages.buildPythonPackage rec {
       #license = with licenses; [ x ];
       maintainers = with maintainers; [ harrys522 ];
     };
-}
\ No newline at end of file
+}
