From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] treewide: add name argument to calls to testers.shellcheck
Date: Fri, 28 Feb 2025 23:54:52 +0000
Message-ID: <385940.patch.cd7df192e3f7@nixpkgs.nixlore.dev>
In-Reply-To: <385940@nixpkgs.nixlore.dev>
References: <385940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385940/commits/cd7df192e3f771201a0c574801d0d72359454327
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix-channel/test.nix    | 1 +
 nixos/modules/system/activation/lib/test.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/modules/config/nix-channel/test.nix b/nixos/modules/config/nix-channel/test.nix
index 4b00cf9db3c4..4692e01f12b1 100644
--- a/nixos/modules/config/nix-channel/test.nix
+++ b/nixos/modules/config/nix-channel/test.nix
@@ -5,6 +5,7 @@ let
   inherit (lib) fileset;
 
   runShellcheck = testers.shellcheck {
+    name = "activation-check";
     src = fileset.toSource {
       root = ./.;
       fileset = fileset.unions [
diff --git a/nixos/modules/system/activation/lib/test.nix b/nixos/modules/system/activation/lib/test.nix
index 798417278dc5..34d55e0bbe62 100644
--- a/nixos/modules/system/activation/lib/test.nix
+++ b/nixos/modules/system/activation/lib/test.nix
@@ -31,6 +31,7 @@ let
   };
 
   runShellcheck = testers.shellcheck {
+    name = "activation-lib";
     src = runTests.src;
   };
 
