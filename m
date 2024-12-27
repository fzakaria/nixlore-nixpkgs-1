From: "usertam" <heiyiutam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-common: remove azure-agent.nix import
Date: Fri, 27 Dec 2024 20:38:02 +0000
Message-ID: <368640.patch.9e507e7ba250@nixpkgs.nixlore.dev>
In-Reply-To: <368640@nixpkgs.nixlore.dev>
References: <368640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368640/commits/9e507e7ba250a02d3afcab3a65259fd3c640b6d8
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-common.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/azure-common.nix b/nixos/modules/virtualisation/azure-common.nix
index d8d835dd303d..18cb522e60c6 100644
--- a/nixos/modules/virtualisation/azure-common.nix
+++ b/nixos/modules/virtualisation/azure-common.nix
@@ -15,11 +15,10 @@ in
 
   imports = [
     ../profiles/headless.nix
-    ./azure-agent.nix
   ];
 
   config = {
-    virtualisation.azure.agent.enable = true;
+    services.waagent.enable = true;
 
     boot.kernelParams = [ "console=ttyS0" "earlyprintk=ttyS0" "rootdelay=300" "panic=1" "boot.panic_on_fail" ];
     boot.initrd.kernelModules = [ "hv_vmbus" "hv_netvsc" "hv_utils" "hv_storvsc" ];
