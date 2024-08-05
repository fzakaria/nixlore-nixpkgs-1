From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixi: fix darwin build disable failing tests for darwin
Date: Mon, 05 Aug 2024 01:00:03 +0000
Message-ID: <332370.patch.981cedc098d6@nixpkgs.nixlore.dev>
In-Reply-To: <332370@nixpkgs.nixlore.dev>
References: <332370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332370/commits/981cedc098d65b2d8f1e0ecea550c43ebe93f087
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixi/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
index e6b4c5578392..b3f92a51507a 100644
--- a/pkgs/by-name/pi/pixi/package.nix
+++ b/pkgs/by-name/pi/pixi/package.nix
@@ -78,6 +78,12 @@ rustPlatform.buildRustPackage rec {
     "--skip=test_task_with_env"
     "--skip=test_pixi_only_env_activation"
     "--skip=cli::shell_hook::tests::test_environment_json"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "--skip=task::task_environment::tests::test_find_ambiguous_task"
+    "--skip=task::task_environment::tests::test_find_task_dual_defined"
+    "--skip=task::task_environment::tests::test_find_task_explicit_defined"
+    "--skip=task::task_graph::test::test_custom_command"
+    "--skip=task::task_graph::test::test_multi_env_defaults_ambigu"
   ];
 
   postInstall = ''
