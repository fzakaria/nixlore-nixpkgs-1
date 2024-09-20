From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.nixos.evalModules (experimental): Add meta.nix
Date: Fri, 20 Sep 2024 11:20:24 +0000
Message-ID: <343243.patch.8ad798fcf54f@nixpkgs.nixlore.dev>
In-Reply-To: <343243@nixpkgs.nixlore.dev>
References: <343243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343243/commits/8ad798fcf54f74aafccc0946cccfe23373e3c6bc
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally every module has a set of maintainers, so having to specify
meta.nix manually is just busywork. All configurations will need it.
---
 nixos/lib/eval-config-minimal.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/eval-config-minimal.nix b/nixos/lib/eval-config-minimal.nix
index 036389121973..d02de0083f66 100644
--- a/nixos/lib/eval-config-minimal.nix
+++ b/nixos/lib/eval-config-minimal.nix
@@ -37,7 +37,10 @@ let
   #       In other words, only the public interface of nixos.evalModules
   #       is experimental.
   lib.evalModules {
-    inherit prefix modules;
+    inherit prefix;
+    modules = [
+      ../modules/misc/meta.nix
+    ] ++ modules;
     class = "nixos";
     specialArgs = {
       modulesPath = builtins.toString ../modules;
