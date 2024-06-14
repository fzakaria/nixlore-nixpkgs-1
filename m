From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] tests/nvidia-container-toolkit: more getExe
Date: Fri, 14 Jun 2024 08:13:42 +0000
Message-ID: <319772.patch.1b7f2fe883b0@nixpkgs.nixlore.dev>
In-Reply-To: <319772@nixpkgs.nixlore.dev>
References: <319772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319772/commits/1b7f2fe883b0846b7cc99f0da81d50054d175860
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nvidia-container-toolkit.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/nvidia-container-toolkit.nix b/nixos/tests/nvidia-container-toolkit.nix
index 78d3751eef4d..aa174a8bd7cd 100644
--- a/nixos/tests/nvidia-container-toolkit.nix
+++ b/nixos/tests/nvidia-container-toolkit.nix
@@ -39,7 +39,7 @@ import ./make-test-python.nix (
         name = "cdi-test";
         tag = "latest";
         config = {
-          Cmd = [ "${testCDIScript}/bin/test-cdi" ];
+          Cmd = [ (lib.getExe testCDIScript) ];
         };
         copyToRoot = (
           with pkgs.dockerTools;
