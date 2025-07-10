From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: fix tests in darwin
Date: Thu, 10 Jul 2025 19:01:47 +0000
Message-ID: <424131.patch.f0d3ddf259da@nixpkgs.nixlore.dev>
In-Reply-To: <424131@nixpkgs.nixlore.dev>
References: <424131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424131/commits/f0d3ddf259dabef1fc340ce6a3d37703eaa7c083
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #423988.

(cherry picked from commit 306c312fc14fbec6bc4854da10b533082590475f)
---
 .../by-name/ni/nixos-rebuild-ng/src/tests/test_models.py | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
index 90c3060e9ce4..c2abc9501bb9 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_models.py
@@ -108,9 +108,9 @@ def test_flake_from_arg(
             return_value=True,
         ),
         patch(
-            "pathlib.Path.is_symlink",
+            "pathlib.Path.resolve",
             autospec=True,
-            return_value=False,
+            return_value=Path("/etc/nixos/flake.nix"),
         ),
     ):
         assert m.Flake.from_arg(None, None) == m.Flake(
@@ -123,11 +123,6 @@ def test_flake_from_arg(
             autospec=True,
             return_value=True,
         ),
-        patch(
-            "pathlib.Path.is_symlink",
-            autospec=True,
-            return_value=True,
-        ),
         patch(
             "pathlib.Path.resolve",
             autospec=True,
