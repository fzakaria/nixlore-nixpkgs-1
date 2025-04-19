From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] python312Packages.gymnasium: skip failing tests
Date: Sat, 19 Apr 2025 17:02:10 +0000
Message-ID: <400125.patch.d33dda632786@nixpkgs.nixlore.dev>
In-Reply-To: <400125@nixpkgs.nixlore.dev>
References: <400125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400125/commits/d33dda63278614cde44eb75ab90c94f4b4f68365
X-GitHub-Login: khabdrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Farama-Foundation/Gymnasium/issues/1360
https://github.com/Farama-Foundation/Gymnasium/pull/1361
---
 pkgs/development/python-modules/gymnasium/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/gymnasium/default.nix b/pkgs/development/python-modules/gymnasium/default.nix
index a87833f8bb63..c98c3d7cb119 100644
--- a/pkgs/development/python-modules/gymnasium/default.nix
+++ b/pkgs/development/python-modules/gymnasium/default.nix
@@ -90,6 +90,15 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
+    # Fails since jax 0.6.0
+    # Fixed on master https://github.com/Farama-Foundation/Gymnasium/commit/94019feee1a0f945b9569cddf62780f4e1a224a5
+    # TODO: un-skip at the next release
+    "test_all_env_api"
+    "test_env_determinism_rollout"
+    "test_jax_to_numpy_wrapper"
+    "test_pickle_env"
+    "test_roundtripping"
+
     # Succeeds for most environments but `test_render_modes[Reacher-v4]` fails because it requires
     # OpenGL access which is not possible inside the sandbox.
     "test_render_mode"
