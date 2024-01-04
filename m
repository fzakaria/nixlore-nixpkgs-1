From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] src: migrate to by-name
Date: Thu, 04 Jan 2024 01:58:21 +0000
Message-ID: <278610.patch.4a42a2bafc08@nixpkgs.nixlore.dev>
In-Reply-To: <278610@nixpkgs.nixlore.dev>
References: <278610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278610/commits/4a42a2bafc08a6a54894f2f4a4034c4b186ec8b1
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/src/default.nix        | 61 -------------------
 pkgs/by-name/sr/src/package.nix               | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 61 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/applications/version-management/src/default.nix
 create mode 100644 pkgs/by-name/sr/src/package.nix

diff --git a/pkgs/applications/version-management/src/default.nix b/pkgs/applications/version-management/src/default.nix
deleted file mode 100644
index 8db0c8469dd1..000000000000
--- a/pkgs/applications/version-management/src/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, git
-, makeWrapper
-, python3
-, rcs
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "src";
-  version = "1.32";
-
-  src = fetchFromGitLab {
-    owner = "esr";
-    repo = "src";
-    rev = finalAttrs.version;
-    hash = "sha256-gVB0BdnrJ1ew49t9j5zlLpBC4WP9xxYlU26ilOWtq08=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-
-  buildInputs = [
-    git
-    python3
-    rcs
-  ];
-
-  preConfigure = ''
-    patchShebangs .
-  '';
-
-  makeFlags = [
-    "prefix=${placeholder "out"}"
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/src \
-      --suffix PATH ":" "${rcs}/bin"
-  '';
-
-  meta = with lib; {
-    homepage = "http://www.catb.org/esr/src/";
-    description = "Simple single-file revision control";
-    longDescription = ''
-      SRC, acronym of Simple Revision Control, is RCS/SCCS reloaded with a
-      modern UI, designed to manage single-file solo projects kept more than one
-      to a directory. Use it for FAQs, ~/bin directories, config files, and the
-      like. Features integer sequential revision numbers, a command set that
-      will seem familiar to Subversion/Git/hg users, and no binary blobs
-      anywhere.
-    '';
-    changelog = "https://gitlab.com/esr/src/-/raw/${finalAttrs.version}/NEWS.adoc";
-    license = licenses.bsd2;
-    mainProgram = "src";
-    maintainers = with maintainers; [ AndersonTorres ];
-    inherit (python3.meta) platforms;
-  };
-})
diff --git a/pkgs/by-name/sr/src/package.nix b/pkgs/by-name/sr/src/package.nix
new file mode 100644
index 000000000000..8db0c8469dd1
--- /dev/null
+++ b/pkgs/by-name/sr/src/package.nix
@@ -0,0 +1,61 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, git
+, makeWrapper
+, python3
+, rcs
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "src";
+  version = "1.32";
+
+  src = fetchFromGitLab {
+    owner = "esr";
+    repo = "src";
+    rev = finalAttrs.version;
+    hash = "sha256-gVB0BdnrJ1ew49t9j5zlLpBC4WP9xxYlU26ilOWtq08=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    git
+    python3
+    rcs
+  ];
+
+  preConfigure = ''
+    patchShebangs .
+  '';
+
+  makeFlags = [
+    "prefix=${placeholder "out"}"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/src \
+      --suffix PATH ":" "${rcs}/bin"
+  '';
+
+  meta = with lib; {
+    homepage = "http://www.catb.org/esr/src/";
+    description = "Simple single-file revision control";
+    longDescription = ''
+      SRC, acronym of Simple Revision Control, is RCS/SCCS reloaded with a
+      modern UI, designed to manage single-file solo projects kept more than one
+      to a directory. Use it for FAQs, ~/bin directories, config files, and the
+      like. Features integer sequential revision numbers, a command set that
+      will seem familiar to Subversion/Git/hg users, and no binary blobs
+      anywhere.
+    '';
+    changelog = "https://gitlab.com/esr/src/-/raw/${finalAttrs.version}/NEWS.adoc";
+    license = licenses.bsd2;
+    mainProgram = "src";
+    maintainers = with maintainers; [ AndersonTorres ];
+    inherit (python3.meta) platforms;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3c9f1ea7959..254870358901 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35486,8 +35486,6 @@ with pkgs;
 
   ltunify = callPackage ../tools/misc/ltunify { };
 
-  src = callPackage ../applications/version-management/src { };
-
   ssrc = callPackage ../applications/audio/ssrc { };
 
   stalonetray = callPackage ../applications/window-managers/stalonetray { };
