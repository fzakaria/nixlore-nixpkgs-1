From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/41] nixos-rebuild-ng: fix --build-host
Date: Fri, 29 Nov 2024 20:14:01 +0000
Message-ID: <360215.patch.7d58c66881eb@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215/commits/7d58c66881eba7fdc4701664b6393c4bf035d585
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-rebuild-ng/src/nixos_rebuild/__init__.py   |  2 +-
 .../ni/nixos-rebuild-ng/src/tests/test_main.py       | 12 +++++++++++-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index cff4f4f7c945..ad4b757878dd 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -230,7 +230,7 @@ def execute(argv: list[str]) -> None:
                 nix.copy_closure(
                     path_to_config,
                     to_host=target_host,
-                    from_host=None,
+                    from_host=build_host,
                     **copy_flags,
                 )
                 nix.set_profile(
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
index 70fc0e7045ea..eeecf9445978 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_main.py
@@ -342,7 +342,7 @@ def test_execute_nix_switch_flake_build_host(
         ]
     )
 
-    assert mock_run.call_count == 5
+    assert mock_run.call_count == 6
     mock_run.assert_has_calls(
         [
             call(
@@ -380,6 +380,16 @@ def test_execute_nix_switch_flake_build_host(
                 stdout=PIPE,
                 **DEFAULT_RUN_KWARGS,
             ),
+            call(
+                [
+                    "nix-copy-closure",
+                    "--from",
+                    "user@localhost",
+                    config_path,
+                ],
+                check=True,
+                **DEFAULT_RUN_KWARGS,
+            ),
             call(
                 [
                     "nix-env",
