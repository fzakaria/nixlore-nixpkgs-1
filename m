From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] tests/nvidia-container-toolkit: more getExe
Date: Tue, 27 Aug 2024 11:19:07 +0000
Message-ID: <337685.patch.82da0644ffdc@nixpkgs.nixlore.dev>
In-Reply-To: <337685@nixpkgs.nixlore.dev>
References: <337685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337685/commits/82da0644ffdcf6160a828264b819b7d4a678b20b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1b7f2fe883b0846b7cc99f0da81d50054d175860)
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
