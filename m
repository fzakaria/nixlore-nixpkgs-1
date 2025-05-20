From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/32] redirect handles id removal
Date: Tue, 20 May 2025 14:26:22 +0000
Message-ID: <409083.patch.466aa801c1df@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/466aa801c1df16c2d9c96703c4eb3a69fef673bd
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_render_docs/redirects.js                |  7 ++++++-
 .../src/nixos_render_docs/redirects.py                | 11 +++++++----
 .../src/tests/samples/test_chapters/redirects.json    |  2 --
 3 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.js b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.js
index 9f5c9a03dc7b..af44cd2c25d4 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.js
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.js
@@ -33,5 +33,10 @@ function relativePathFrom(origin, to) {
 }
 
 if (redirects[anchor] && redirects[anchor] !== current_location) {
-	document.location.href = relativePathFrom(current_location, redirects[anchor]);
+    redirect_path = relativePathFrom(current_location, redirects[anchor]);
+    if (!redirect_path.includes('#')) {
+        redirect_path = redirect_path + "#" + anchor;
+    }
+
+	document.location.href = redirect_path;
 }
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
index afd73648d42a..acc003577844 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
@@ -170,8 +170,9 @@ class Redirects:
                 if '#' not in location:
                     continue
                 path, anchor = location.split('#')
-                if path not in [target, *paths_to_target]:
-                    continue
+                # FIXME: Quick fix so that each file get the information to redirect to anywhere
+                # if path not in [target, *paths_to_target]:
+                #    continue
                 _, id_to_redirect_to = locations[0].split("#")
                 client_redirects[anchor] = self._xref_targets[id_to_redirect_to].href_from(current_location)
         return client_redirects
@@ -185,7 +186,9 @@ class Redirects:
         return server_redirects
 
     def get_redirect_script(self, target: str, current_location: str) -> str:
-        # client_redirects = self.get_client_redirects(target, current_location)
-        id_to_location = { id:xref.path for (id, xref) in self._xref_targets.items() }
+        client_redirects = self.get_client_redirects(target, current_location)
+
+        id_to_location = { id:xref.path for (id, xref) in self._xref_targets.items() } | client_redirects
         script = self._redirects_script.replace("LOCATION_PLACEHOLDER", current_location)
+
         return script.replace('REDIRECTS_PLACEHOLDER', json.dumps(id_to_location))
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
index 6294e4d36726..d4dda8d09bb1 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/redirects.json
@@ -15,11 +15,9 @@
   "p1-chapters": [
     "index.html#p1-chapters"
   ],
-
   "p1-ch1-t1": [
     "index.html#p1-chapters"
   ],
-
   "p1-ch1-t2": [
     "index.html#p1-chapters"
   ],
