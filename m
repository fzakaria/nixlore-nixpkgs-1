From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] no-broken-symlinks: restrict checks to symlinks pointing inside the store
Date: Fri, 24 Jan 2025 00:08:00 +0000
Message-ID: <376261.patch.b2416f448507@nixpkgs.nixlore.dev>
In-Reply-To: <376261@nixpkgs.nixlore.dev>
References: <376261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376261/commits/b2416f44850769715167c68a7e5d28d756dc23d6
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.chapter.md                       |  4 ++++
 .../setup-hooks/no-broken-symlinks.sh              |  5 +++++
 pkgs/test/stdenv/no-broken-symlinks.nix            | 14 ++++++++++++++
 3 files changed, 23 insertions(+)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 868a7543d9ad..ed29d8459c33 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1377,6 +1377,10 @@ This setup hook checks for, reports, and (by default) fails builds when "broken"
 
 This hook can be disabled by setting `dontCheckForBrokenSymlinks`.
 
+::: {.note}
+The hook only considers symlinks with targets inside the Nix store.
+:::
+
 ::: {.note}
 The check for reflexivity is direct and does not account for transitivity, so this hook will not prevent cycles in symlinks.
 :::
diff --git a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
index e4acaa1ec114..6609c08e8436 100644
--- a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
+++ b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
@@ -45,6 +45,11 @@ noBrokenSymlinks() {
       symlinkTarget="$(realpath --no-symlinks --canonicalize-missing "$pathParent/$symlinkTarget")"
     fi
 
+    if [[ $symlinkTarget != "$NIX_STORE"/* ]]; then
+      nixInfoLog "symlink $path points outside the Nix store; ignoring"
+      continue
+    fi
+
     if [[ $path == "$symlinkTarget" ]]; then
       nixErrorLog "the symlink $path is reflexive $symlinkTarget"
       numReflexiveSymlinks+=1
diff --git a/pkgs/test/stdenv/no-broken-symlinks.nix b/pkgs/test/stdenv/no-broken-symlinks.nix
index 0eb0ef0f982e..dfc25745f471 100644
--- a/pkgs/test/stdenv/no-broken-symlinks.nix
+++ b/pkgs/test/stdenv/no-broken-symlinks.nix
@@ -22,6 +22,10 @@ let
     ln -s${if absolute then "r" else ""} "$out/valid" "$out/valid-symlink"
   '';
 
+  mkValidSymlinkOutsideNixStore = absolute: ''
+    ln -s${if absolute then "r" else ""} "/etc/my_file" "$out/valid-symlink"
+  '';
+
   testBuilder =
     {
       name,
@@ -188,4 +192,14 @@ in
     name = "pass-valid-symlink-absolute";
     commands = [ (mkValidSymlink true) ];
   };
+
+  pass-valid-symlink-outside-nix-store-relative = testBuilder {
+    name = "pass-valid-symlink-outside-nix-store-relative";
+    commands = [ (mkValidSymlinkOutsideNixStore false) ];
+  };
+
+  pass-valid-symlink-outside-nix-store-absolute = testBuilder {
+    name = "pass-valid-symlink-outside-nix-store-absolute";
+    commands = [ (mkValidSymlinkOutsideNixStore true) ];
+  };
 }
