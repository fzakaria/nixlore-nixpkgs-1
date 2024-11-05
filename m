From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] factorio: make update.py more robust about missing experimental versions
Date: Tue, 05 Nov 2024 11:26:32 +0000
Message-ID: <353803.patch.1fb641c26dd1@nixpkgs.nixlore.dev>
In-Reply-To: <353803@nixpkgs.nixlore.dev>
References: <353803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353803/commits/1fb641c26dd115408674df7da06895e2e081ba8f
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When experimental==stable for Space Age, the experimental.expansion key
just goes missing, so we need to fall back to stable in that case.

(cherry picked from commit b9b0f03e881fc941f82ee6bf038590fefab54ae4)
---
 pkgs/by-name/fa/factorio/update.py | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/update.py b/pkgs/by-name/fa/factorio/update.py
index 0b04571cac4c..f7be9b368fd7 100755
--- a/pkgs/by-name/fa/factorio/update.py
+++ b/pkgs/by-name/fa/factorio/update.py
@@ -101,8 +101,12 @@ def generate_our_versions(factorio_versions: FactorioVersionsJSON) -> OurVersion
 
     # Deal with times where there's no experimental version
     for rc in RELEASE_CHANNELS:
-        if not factorio_versions[rc.name]:
+        if rc.name not in factorio_versions or not factorio_versions[rc.name]:
             factorio_versions[rc.name] = factorio_versions['stable']
+        for rt in RELEASE_TYPES:
+            if rt.name not in factorio_versions[rc.name] or not factorio_versions[rc.name][rt.name]:
+                factorio_versions[rc.name][rt.name] = factorio_versions['stable'][rt.name]
+
 
     for system in SYSTEMS:
         for release_type in RELEASE_TYPES:
@@ -185,7 +189,7 @@ def main(argv):
     if old_our_versions:
         logging.info('Merging in old hashes')
         new_our_versions = merge_versions(old_our_versions, new_our_versions)
-    logging.info('Fetching necessary tars to get hashes')
+    logging.info('Updating hashes from Factorio SHA256')
     new_our_versions = fill_in_hash(new_our_versions, factorio_hashes)
     with open(our_versions_path, 'w') as f:
         logging.info('Writing versions.json to %s', our_versions_path)
