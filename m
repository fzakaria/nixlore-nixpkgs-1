From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmware-horizon-client: fix fhsenv version
Date: Sun, 08 Dec 2024 11:08:02 +0000
Message-ID: <363164.patch.71fa8183786f@nixpkgs.nixlore.dev>
In-Reply-To: <363164@nixpkgs.nixlore.dev>
References: <363164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363164/commits/71fa8183786ff77b199a246495a85d711572eac2
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/vmware-horizon-client/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
index e223dfad5abe..c60a695bcca9 100644
--- a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
+++ b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
@@ -67,10 +67,10 @@ let
     '';
   };
 
-  vmwareFHSUserEnv = name: buildFHSEnv {
-    inherit name;
+  vmwareFHSUserEnv = pname: buildFHSEnv {
+    inherit pname version;
 
-    runScript = "${vmwareHorizonClientFiles}/bin/${name}_wrapper";
+    runScript = "${vmwareHorizonClientFiles}/bin/${pname}_wrapper";
 
     targetPkgs = pkgs: with pkgs; [
       at-spi2-atk
