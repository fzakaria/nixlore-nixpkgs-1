From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos-rebuild-ng: assert if get_qualified_name is used by internal modules
Date: Wed, 21 May 2025 16:09:00 +0000
Message-ID: <409472.patch.df20fc4cbbdf@nixpkgs.nixlore.dev>
In-Reply-To: <409472@nixpkgs.nixlore.dev>
References: <409472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409472/commits/df20fc4cbbdf493e3cb0eac123d7baeb9b321b80
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b1a205154c8facdd58a3bc9922780ae2416a9dca)
---
 pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py
index 77ddad740865..c7a2a29ee3dc 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/helpers.py
@@ -8,4 +8,8 @@ def get_qualified_name(
 ) -> str:
     module_name = getattr(module, "__name__", method.__module__)
     method_name = getattr(method, "__qualname__", method.__name__)
-    return f"{module_name}.{method_name}"
+    name = f"{module_name}.{method_name}"
+    assert name.startswith("nixos_rebuild"), (
+        f"Non-internal module '{name}' called with 'get_qualified_name'"
+    )
+    return name
