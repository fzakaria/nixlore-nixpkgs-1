From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/32] relative path rework
Date: Tue, 20 May 2025 14:26:20 +0000
Message-ID: <409083.patch.6e18c87c4e74@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/6e18c87c4e74a6745fbb951460b4c382e2f4da6b
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_render_docs/redirects.js        | 36 ++++++++++++++++++-
 .../src/nixos_render_docs/utils.py            | 30 +++++++++-------
 2 files changed, 53 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.js b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.js
index 38d7734735e9..9f5c9a03dc7b 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.js
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.js
@@ -1,3 +1,37 @@
 const anchor = document.location.hash.substring(1);
+const current_location = "LOCATION_PLACEHOLDER";
 const redirects = REDIRECTS_PLACEHOLDER;
-if (redirects[anchor]) document.location.href = redirects[anchor];
+
+function relativePathFrom(origin, to) {
+    // Split paths into parts, removing empty segments
+    const originParts = origin.split('/').filter(p => p);
+    const toParts = to.split('/').filter(p => p);
+
+    // Get directory parts (exclude filename from origin)
+    const originDir = originParts.slice(0, -1);
+
+    // Find common path length
+    let commonLength = 0;
+    const minLength = Math.min(originDir.length, toParts.length);
+
+    for (let i = 0; i < minLength; i++) {
+        if (originDir[i] === toParts[i]) {
+            commonLength++;
+        } else {
+            break;
+        }
+    }
+
+    // Calculate steps up and down
+    const stepsUp = originDir.length - commonLength;
+    const stepsDown = toParts.slice(commonLength);
+
+    // Build relative path
+    const result = Array(stepsUp).fill('..').concat(stepsDown);
+
+    return result.length === 0 ? '.' : result.join('/');
+}
+
+if (redirects[anchor] && redirects[anchor] !== current_location) {
+	document.location.href = relativePathFrom(current_location, redirects[anchor]);
+}
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/utils.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/utils.py
index dbecf8a98e03..358426995733 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/utils.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/utils.py
@@ -24,20 +24,26 @@ class Freezeable:
 
 @cache
 def relative_path_from(origin: str, to: str) -> str:
-    path_to = Path(origin)
-    path_from = Path(to)
+    """
+    Calculate the relative path from origin file to destination file.
 
-    if path_to.root != path_from.root:
-        path_to = path_to.absolute()
-        path_from = path_from.absolute()
+    Args:
+        origin: The starting file path
+        to: The target file path to reach
 
-    nb_back = 0
-    while not path_from.is_relative_to(path_to.parent):
-        print(path_to, path_from)
+    Returns:
+        A relative path string that leads from origin to destination
 
-        path_to = path_to.parent
-        nb_back += 1
+    Example:
+        relative_path_from("index.html", "part1/chapters.html")
+        # Returns: "part1/chapters.html"
+    """
+    origin_path = Path(origin).resolve()
+    to_path = Path(to).resolve()
 
-    backtrack = "/".join([".." for _ in range(0, nb_back)])
+    # For file-to-file navigation, we calculate from the origin file's parent directory
+    origin_dir = origin_path.parent
 
-    return str(backtrack / path_from.relative_to(path_to.parent))
+    # Calculate relative path from origin's directory to destination
+    relative = to_path.relative_to(origin_dir, walk_up=True)
+    return str(relative)
