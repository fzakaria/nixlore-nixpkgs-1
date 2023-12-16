From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] mpich: deprecate stringly-typed withPm
Date: Sat, 16 Dec 2023 19:30:18 +0000
Message-ID: <274804.patch.95ae31a015c0@nixpkgs.nixlore.dev>
In-Reply-To: <274804@nixpkgs.nixlore.dev>
References: <274804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274804/commits/95ae31a015c0f6dbfadc579eb84dc73c006ce4cc
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2405.section.md |  2 ++
 pkgs/development/libraries/mpich/default.nix      | 10 +++-------
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 648064643930..65f198552caa 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -171,5 +171,7 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
   replaces the need for the `extraPackages` option, this option will be
   deprecated in future releases.
 
+- The `mpich` package expression now requires `withPm` to be a list, e.g. `"hydra:gforker"` becomes `[ "hydra" "gforker" ]`.
+
 - QtMultimedia has changed its default backend to `QT_MEDIA_BACKEND=ffmpeg` (previously `gstreamer` on Linux or `darwin` on MacOS).
   The previous native backends remain available but are now minimally maintained. Refer to [upstream documentation](https://doc.qt.io/qt-6/qtmultimedia-index.html#ffmpeg-as-the-default-backend) for further details about each platform.
diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
index 5b52e9d34ae7..f53a3268b739 100644
--- a/pkgs/development/libraries/mpich/default.nix
+++ b/pkgs/development/libraries/mpich/default.nix
@@ -13,11 +13,7 @@
 } :
 
 let
-  processManagers = if builtins.isList withPm then
-    withPm
-  else
-    builtins.filter builtins.isString (builtins.split ":" withPm);
-  withPm' = if processManagers != [ ] then builtins.concatStringsSep ":" processManagers else "no";
+  withPmStr = if withPm != [ ] then builtins.concatStringsSep ":" withPm else "no";
 in
 
 assert (ch4backend.pname == "ucx" || ch4backend.pname == "libfabric");
@@ -35,7 +31,7 @@ stdenv.mkDerivation  rec {
 
   configureFlags = [
     "--enable-shared"
-    "--with-pm=${withPm'}"
+    "--with-pm=${withPmStr}"
   ] ++ lib.optionals (lib.versionAtLeast gfortran.version "10") [
     "FFLAGS=-fallow-argument-mismatch" # https://github.com/pmodels/mpich/issues/4300
     "FCFLAGS=-fallow-argument-mismatch"
@@ -60,7 +56,7 @@ stdenv.mkDerivation  rec {
 
   meta = with lib; {
     # As far as we know, --with-pmix silently disables all of `--with-pm`
-    broken = pmixSupport && processManagers != [ ];
+    broken = pmixSupport && withPm != [ ];
 
     description = "Implementation of the Message Passing Interface (MPI) standard";
 
