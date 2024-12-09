From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] doc: titanium tombstone
Date: Mon, 09 Dec 2024 22:49:46 +0000
Message-ID: <363755.patch.1a541c0feef0@nixpkgs.nixlore.dev>
In-Reply-To: <363755@nixpkgs.nixlore.dev>
References: <363755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363755/commits/1a541c0feef040af33814e3b0ef591e5738afb61
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/manual.md.in                              |  4 ++++
 doc/redirects.json                            | 21 +++++++++++++++++++
 doc/release-notes/release-notes.md            |  7 +++++++
 doc/release-notes/rl-2505.section.md          | 19 +++++++++++++++++
 nixos/doc/manual/default.nix                  |  2 ++
 nixos/doc/manual/redirects.json               | 20 ++++++++++++++----
 .../manual/release-notes/rl-2505.section.md   | 12 +++--------
 7 files changed, 72 insertions(+), 13 deletions(-)
 create mode 100644 doc/release-notes/release-notes.md
 create mode 100644 doc/release-notes/rl-2505.section.md

diff --git a/doc/manual.md.in b/doc/manual.md.in
index e5f58a23a399..07e587190d84 100644
--- a/doc/manual.md.in
+++ b/doc/manual.md.in
@@ -14,3 +14,7 @@ development.md
 contributing.md
 interoperability.md
 ```
+
+```{=include=} appendix html:into-file=//release-notes.html
+release-notes/release-notes.md
+```
diff --git a/doc/redirects.json b/doc/redirects.json
index 4b05cb27d1c6..330c25effc14 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -1,4 +1,7 @@
 {
+  "chap-release-notes": [
+    "release-notes.html#chap-release-notes"
+  ],
   "nixpkgs-manual": [
     "index.html#nixpkgs-manual"
   ],
@@ -50,6 +53,24 @@
   "chap-overlays": [
     "index.html#chap-overlays"
   ],
+  "sec-nixpkgs-release-25.05": [
+    "release-notes.html#sec-nixpkgs-release-25.05"
+  ],
+  "sec-nixpkgs-release-25.05-incompatibilities": [
+    "release-notes.html#sec-nixpkgs-release-25.05-incompatibilities"
+  ],
+  "sec-nixpkgs-release-25.05-incompatibilities-titanium-removed": [
+    "release-notes.html#sec-nixpkgs-release-25.05-incompatibilities-titanium-removed",
+    "index.html#titanium",
+    "index.html#building-a-titanium-app",
+    "index.html#emulating-or-simulating-the-app"
+  ],
+  "sec-nixpkgs-release-25.05-lib": [
+    "release-notes.html#sec-nixpkgs-release-25.05-lib"
+  ],
+  "sec-nixpkgs-release-25.05-lib-breaking": [
+    "release-notes.html#sec-nixpkgs-release-25.05-lib-breaking"
+  ],
   "sec-overlays-install": [
     "index.html#sec-overlays-install"
   ],
diff --git a/doc/release-notes/release-notes.md b/doc/release-notes/release-notes.md
new file mode 100644
index 000000000000..454ea7c50a9e
--- /dev/null
+++ b/doc/release-notes/release-notes.md
@@ -0,0 +1,7 @@
+# Release Notes {#chap-release-notes}
+
+This section lists the release notes for each stable version of Nixpkgs and current unstable revision.
+
+```{=include=} sections
+rl-2505.section.md
+```
diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
new file mode 100644
index 000000000000..9fa72cc1f484
--- /dev/null
+++ b/doc/release-notes/rl-2505.section.md
@@ -0,0 +1,19 @@
+# Nixpkgs 25.05 (2025.05/??) {#sec-nixpkgs-release-25.05}
+
+## Backward Incompatibilities {#sec-nixpkgs-release-25.05-incompatibilities}
+
+<!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
+
+<!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
+
+### Titanium removed {#sec-nixpkgs-release-25.05-incompatibilities-titanium-removed}
+
+- `titaniumenv`, `titanium`, and `titanium-alloy` have been removed due to lack of maintenance in Nixpkgs.
+
+## Nixpkgs Library {#sec-nixpkgs-release-25.05-lib}
+
+### Breaking changes {#sec-nixpkgs-release-25.05-lib-breaking}
+
+- Structure of the `functor` of some types has changed. `functor` is an implementation detail and should not be relied upon. If you did rely on it let us know in this [PR](https://github.com/NixOS/nixpkgs/pull/363565).
+  - [`lib.types.enum`](https://nixos.org/manual/nixos/unstable/#sec-option-types-basic): Previously the `functor.payload` was the list of enum values directly. Now it is an attribute set containing the values in the `values` attribute.
+  - [`lib.types.separatedString`](https://nixos.org/manual/nixos/unstable/#sec-option-types-string): Previously the `functor.payload` was the seperator directly. Now it is an attribute set containing the seperator in the `sep` attribute.
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 177a05b37532..5b171420b24d 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -79,6 +79,8 @@ let
   prepareManualFromMD = ''
     cp -r --no-preserve=all $inputs/* .
 
+    cp -r ${../../../doc/release-notes} ./release-notes-nixpkgs
+
     substituteInPlace ./manual.md \
       --replace-fail '@NIXOS_VERSION@' "${version}"
     substituteInPlace ./configuration/configuration.md \
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 428dbdcc54c2..106148d1dd04 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1886,11 +1886,23 @@
   "sec-release-25.05-notable-changes": [
     "release-notes.html#sec-release-25.05-notable-changes"
   ],
-  "sec-release-25.05-lib": [
-    "release-notes.html#sec-release-25.05-lib"
+  "sec-nixpkgs-release-25.05": [
+    "release-notes.html#sec-nixpkgs-release-25.05"
   ],
-  "sec-release-25.05-lib-breaking": [
-    "release-notes.html#sec-release-25.05-lib-breaking"
+  "sec-nixpkgs-release-25.05-incompatibilities": [
+    "release-notes.html#sec-nixpkgs-release-25.05-incompatibilities"
+  ],
+  "sec-nixpkgs-release-25.05-incompatibilities-titanium-removed": [
+    "release-notes.html#sec-nixpkgs-release-25.05-incompatibilities-titanium-removed",
+    "index.html#titanium",
+    "index.html#building-a-titanium-app",
+    "index.html#emulating-or-simulating-the-app"
+  ],
+  "sec-nixpkgs-release-25.05-lib": [
+    "release-notes.html#sec-nixpkgs-release-25.05-lib"
+  ],
+  "sec-nixpkgs-release-25.05-lib-breaking": [
+    "release-notes.html#sec-nixpkgs-release-25.05-lib-breaking"
   ],
   "sec-release-24.11": [
     "release-notes.html#sec-release-24.11"
diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 473b3ecc365c..2d108ac7ce00 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -221,8 +221,6 @@
 
 - `docker_24` has been removed, as it was EOL with vulnerabilites since June 08, 2024.
 
-- `titaniumenv`, `titanium`, and `titanium-alloy` have been removed due to lack of maintenance in Nixpkgs.
-
 - `containerd` has been updated to v2, which contains breaking changes. See the [containerd
   2.0](https://github.com/containerd/containerd/blob/main/docs/containerd-2.0.md) documentation for more
   details.
@@ -342,10 +340,6 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-## Nixpkgs Library {#sec-release-25.05-lib}
-
-### Breaking changes {#sec-release-25.05-lib-breaking}
-
-- Structure of the `functor` of some types has changed. `functor` is an implementation detail and should not be relied upon. If you did rely on it let us know in this [PR](https://github.com/NixOS/nixpkgs/pull/363565).
-  - [`lib.types.enum`](https://nixos.org/manual/nixos/unstable/#sec-option-types-basic): Previously the `functor.payload` was the list of enum values directly. Now it is an attribute set containing the values in the `values` attribute.
-  - [`lib.types.separatedString`](https://nixos.org/manual/nixos/unstable/#sec-option-types-string): Previously the `functor.payload` was the seperator directly. Now it is an attribute set containing the seperator in the `sep` attribute.
+```{=include=} sections
+../release-notes-nixpkgs/rl-2505.section.md
+```
