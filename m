From: "Jeremy Schlatter" <jeremy@jeremyschlatter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] debase: 2 -> 3
Date: Thu, 08 May 2025 19:15:09 +0000
Message-ID: <405330.patch.ccb8f03cb592@nixpkgs.nixlore.dev>
In-Reply-To: <405330@nixpkgs.nixlore.dev>
References: <405330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405330/commits/ccb8f03cb5920b9772b1a207011fa24413e88028
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debase/package.nix | 35 ++++++++----------------------
 1 file changed, 9 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/de/debase/package.nix b/pkgs/by-name/de/debase/package.nix
index 2468dd302b24..c4e42b702aa5 100644
--- a/pkgs/by-name/de/debase/package.nix
+++ b/pkgs/by-name/de/debase/package.nix
@@ -9,25 +9,15 @@
 stdenv.mkDerivation rec {
   pname = "debase";
   # NOTE: When updating version, also update commit hash in prePatch.
-  version = "2";
+  version = "3";
 
-  src =
-    (fetchFromGitHub {
-      owner = "toasterllc";
-      repo = "debase";
-      tag = "v${version}";
-      hash = "sha256-6AavH8Ag+879ntcxJDbVgsg8V6U4cxwPQYPKvq2PpoQ=";
-      fetchSubmodules = true;
-    }).overrideAttrs
-      {
-        # Workaround to fetch git@github.com submodules.
-        # See https://github.com/NixOS/nixpkgs/issues/195117
-        #
-        # Already fixed in latest upstream, so delete at next version bump.
-        GIT_CONFIG_COUNT = 1;
-        GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
-        GIT_CONFIG_VALUE_0 = "git@github.com:";
-      };
+  src = fetchFromGitHub {
+    owner = "toasterllc";
+    repo = "debase";
+    tag = "v${version}";
+    hash = "sha256-IOh5TlFHFhIaP5bpQHYzY4wwmQUdwKePmSzEM2qx8oE=";
+    fetchSubmodules = true;
+  };
 
   prePatch = ''
     # xcrun is not available in the Darwin stdenv, but we don't need it anyway.
@@ -36,18 +26,13 @@ stdenv.mkDerivation rec {
 
     # NOTE: Update this when updating version.
     substituteInPlace Makefile \
-      --replace-fail 'git rev-parse HEAD' 'echo bbe9f1737ab229dd370640a4b5d5e742a051c13b' \
+      --replace-fail 'git rev-parse HEAD' 'echo aa083074d67938d50336bd3737c960b038d91134' \
       --replace-fail '$(GITHASHHEADER): .git/HEAD .git/index' '$(GITHASHHEADER):'
   '';
 
   patches = [
     # Ignore debase's vendored copy of libgit2 in favor of the nixpkgs version.
     ./ignore-vendored-libgit2.patch
-    # Already fixed in latest upstream, so delete at next version bump.
-    (fetchpatch {
-      url = "https://github.com/toasterllc/debase/commit/d483c5ac016ac2ef3600e93ae4022cd9d7781c83.patch";
-      hash = "sha256-vVQMOEiLTd46+UknZm8Y197sjyK/kTK/M+9sRX9AssY=";
-    })
   ];
 
   buildInputs = [
@@ -78,8 +63,6 @@ stdenv.mkDerivation rec {
   meta = {
     description = "TUI for drag-and-drop manipulation of git commits";
     homepage = "https://toaster.llc/debase";
-    # The author has not yet specified a license.
-    # See https://github.com/toasterllc/debase/pull/4
     license = lib.licenses.publicDomain;
     mainProgram = "debase";
     maintainers = with lib.maintainers; [
