From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] pkgs/top-level/config.nix: add selinux support
Date: Sat, 05 Apr 2025 01:10:11 +0000
Message-ID: <396168.patch.d7b943f66453@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168/commits/d7b943f66453f1c3977502bddbeeb4c05f7a8e2c
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/config.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 24c2071dcedc..5fd31d337f7c 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -177,6 +177,12 @@ let
       feature = "build packages with ROCm support by default";
     };
 
+    selinuxSupport = mkMassRebuild {
+      type = types.bool;
+      default = false;
+      feature = "build packages with SELinux support by default";
+    };
+
     showDerivationWarnings = mkOption {
       type = types.listOf (types.enum [ "maintainerless" ]);
       default = [ ];
