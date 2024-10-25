From: "tilpner" <git@tilpner.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/version: validate system.stateVersion
Date: Fri, 25 Oct 2024 12:30:56 +0000
Message-ID: <351158.patch.17d3052d4884@nixpkgs.nixlore.dev>
In-Reply-To: <351158@nixpkgs.nixlore.dev>
References: <351158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351158/commits/17d3052d48840c334fdd671c1d113571d4099155
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |   4 +
 nixos/modules/misc/version.nix                | 106 +++++++++++++++++-
 2 files changed, 108 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index ba79250c9d77..2cf06dc006dd 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -219,6 +219,10 @@
   word-breaking. So you want to write `extraArgs = [ "--prefer" "spaced pat" ]`
   rather than previous `extraArgs = [ "--prefer 'spaced pat'" ]`.
 
+- `system.stateVersion` is now validated. If you never changed this yourself, you don't need to do anything. If your `stateVersion` is not a valid NixOS release version (e.g. "25.05" is valid),
+  your system was already at risk of experiencing silent incompatible state updates. If your previous value is a well-formed version but not a valid release (e.g. "23.12"),
+  round down to the nearest actual release. If it wasn't a well-formed version (e.g. "nixos-unstable"), set it to the version of NixOS that you originally installed.
+
 - `nodePackages."@commitlint/config-conventional"` has been removed, as it is a library, and projects should depend on it instead.
 
 - `nodePackages.vls` has been deprecated, as the upstream consumer of it, vetur, has been deprecated by upstream. Upstream suggests migrating to Volar for Vue LSP tooling instead.
diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index b1a58be8ef4c..970d9feae0e7 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -65,6 +65,108 @@ let
   };
   initrdRelease = pkgs.writeText "initrd-release" (attrsToText initrdReleaseContents);
 
+  checkRelease =
+    version:
+    let
+      parts = lib.versions.splitVersion version;
+      isVersion = lib.length parts == 2 && lib.all (p: lib.stringLength p == 2) parts;
+      majorVersion = lib.toIntBase10 (lib.elemAt parts 0);
+      minorVersion = lib.elemAt parts 1;
+
+      # Refer to both https://channels.nixos.org/ and `git log --follow -p .version`.
+      # Some of the early version have never been released as a channel, but are included
+      # anyway for the benefit of nixos-unstable users who used these intermediate versions.
+      # Versions prior to the introduction of the `stateVersion` option have been observed
+      # in usage, so they can't be omitted.
+      versionPatterns = [
+        {
+          fromMajor = 13;
+          minor = [
+            "07"
+            "09"
+            "10"
+          ];
+        }
+        {
+          fromMajor = 14;
+          minor = [
+            "02"
+            "04"
+            "10"
+            "11"
+            "12"
+          ];
+        }
+        {
+          fromMajor = 15;
+          minor = [
+            "04"
+            "05"
+            "06"
+            "07"
+            "08"
+            "09"
+          ];
+        }
+        {
+          fromMajor = 16;
+          minor = [
+            "03"
+            "09"
+          ];
+        }
+        {
+          fromMajor = 17;
+          minor = [
+            "03"
+            "09"
+            "10"
+          ];
+        }
+        {
+          fromMajor = 18;
+          minor = [
+            "03"
+            "09"
+          ];
+        }
+        {
+          fromMajor = 21;
+          minor = [
+            "03"
+            "05"
+            "11"
+          ];
+        }
+        {
+          fromMajor = 22;
+          minor = [
+            "05"
+            "11"
+          ];
+        }
+      ];
+
+      # find the versioning pattern that applies by looking for the first
+      # major version newer than `majorVersion`, and picking the previous pattern
+      patternIndex = lib.lists.findFirstIndex (
+        { fromMajor, ... }: fromMajor > majorVersion
+      ) (lib.length versionPatterns) versionPatterns;
+
+      validMinorVersions =
+        if patternIndex == 0 then [ ] else (lib.elemAt versionPatterns (patternIndex - 1)).minor;
+
+      correctMinorVersion = lib.elem minorVersion validMinorVersions;
+      notNewerThanNixpkgs = lib.versionAtLeast trivial.release version;
+    in
+    isVersion && correctMinorVersion && notNewerThanNixpkgs;
+
+  regexType = types.strMatching "[[:digit:]]{2}\\.[[:digit:]]{2}";
+  releaseType = types.addCheck regexType checkRelease // {
+    name = "nixosRelease";
+    description = "NixOS release version, e.g. \"${trivial.release}\"";
+    descriptionClass = "nonRestrictiveClause";
+  };
 in
 {
   imports = [
@@ -91,7 +193,7 @@ in
 
       release = mkOption {
         readOnly = true;
-        type = types.str;
+        type = releaseType;
         default = trivial.release;
         description = "The NixOS release (e.g. `16.03`).";
       };
@@ -213,7 +315,7 @@ in
     };
 
     stateVersion = mkOption {
-      type = types.str;
+      type = releaseType;
       # TODO Remove this and drop the default of the option so people are forced to set it.
       # Doing this also means fixing the comment in nixos/modules/testing/test-instrumentation.nix
       apply =
