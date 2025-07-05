From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.accelerate: disable test that fails in nixpkgs-review
Date: Sat, 05 Jul 2025 17:27:48 +0000
Message-ID: <422747.patch.f7974155c9d0@nixpkgs.nixlore.dev>
In-Reply-To: <422747@nixpkgs.nixlore.dev>
References: <422747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422747/commits/f7974155c9d01c39e54f2f87d877054035df886b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing test_config_compatibility in two pythons simultaneously causes a port conflict on Darwin.
---
 pkgs/development/python-modules/accelerate/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
index 7c2b4d7bd1ab..f28a304c54dd 100644
--- a/pkgs/development/python-modules/accelerate/default.nix
+++ b/pkgs/development/python-modules/accelerate/default.nix
@@ -149,6 +149,10 @@ buildPythonPackage rec {
     ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
       # RuntimeError: torch_shm_manager: execl failed: Permission denied
       "CheckpointTest"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Fails in nixpkgs-review due to a port conflict with simultaneous python builds
+      "test_config_compatibility"
     ];
 
   disabledTestPaths = lib.optionals (!(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64)) [
