From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] nixos-rebuild-ng: run list_generations in parallel
Date: Thu, 12 Dec 2024 19:41:08 +0000
Message-ID: <364698.patch.49afd97aab9c@nixpkgs.nixlore.dev>
In-Reply-To: <364698@nixpkgs.nixlore.dev>
References: <364698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364698/commits/49afd97aab9c4504bc9c81f5f8be0dfccd9d5ea4
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-rebuild-ng/src/nixos_rebuild/nix.py | 33 +++++++++++--------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
index bca9a5b12c71..54ba8ab6d6b4 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
@@ -1,5 +1,6 @@
 import logging
 import os
+from concurrent.futures import ThreadPoolExecutor
 from datetime import datetime
 from importlib.resources import files
 from pathlib import Path
@@ -337,9 +338,8 @@ def list_generations(profile: Profile) -> list[GenerationJson]:
     Will be formatted in a way that is expected by the output of
     `nixos-rebuild list-generations --json`.
     """
-    generations = get_generations(profile)
-    result = []
-    for generation in reversed(generations):
+
+    def get_generation_info(generation: Generation) -> GenerationJson:
         generation_path = (
             profile.path.parent / f"{profile.path.name}-{generation.id}-link"
         )
@@ -367,19 +367,24 @@ def list_generations(profile: Profile) -> list[GenerationJson]:
             logger.debug("could not get configuration revision: %s", ex)
             configuration_revision = "Unknown"
 
-        result.append(
-            GenerationJson(
-                generation=generation.id,
-                date=generation.timestamp,
-                nixosVersion=nixos_version,
-                kernelVersion=kernel_version,
-                configurationRevision=configuration_revision,
-                specialisations=specialisations,
-                current=generation.current,
-            )
+        return GenerationJson(
+            generation=generation.id,
+            date=generation.timestamp,
+            nixosVersion=nixos_version,
+            kernelVersion=kernel_version,
+            configurationRevision=configuration_revision,
+            specialisations=specialisations,
+            current=generation.current,
         )
 
-    return result
+    # This can be surprisingly slow, especially with lots of generations,
+    # but it is basically IO work so we can run in parallel
+    with ThreadPoolExecutor() as executor:
+        return sorted(
+            executor.map(get_generation_info, get_generations(profile)),
+            key=lambda x: x["generation"],
+            reverse=True,
+        )
 
 
 def repl(attr: str, build_attr: BuildAttr, **nix_flags: Args) -> None:
