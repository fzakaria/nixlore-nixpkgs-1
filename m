From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miriway: 24.09 -> 24.10.1
Date: Wed, 06 Nov 2024 01:12:19 +0000
Message-ID: <353939.patch.a7fcea08bca8@nixpkgs.nixlore.dev>
In-Reply-To: <353939@nixpkgs.nixlore.dev>
References: <353939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353939/commits/a7fcea08bca8615ab9165954c1a7dd2be81f2eb8
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miriway/package.nix | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miriway/package.nix b/pkgs/by-name/mi/miriway/package.nix
index 9ae59bf05347..fe41c1b313b2 100644
--- a/pkgs/by-name/mi/miriway/package.nix
+++ b/pkgs/by-name/mi/miriway/package.nix
@@ -4,35 +4,55 @@
   fetchFromGitHub,
   gitUpdater,
   nixosTests,
+  bash,
   cmake,
+  inotify-tools,
   pkg-config,
   mir,
   libxkbcommon,
+  swaybg,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "miriway";
-  version = "24.09";
+  version = "24.10.1";
 
   src = fetchFromGitHub {
     owner = "Miriway";
     repo = "Miriway";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-/0txc9ynC3rj9tbHwYNlDe2C1DlmjoE2Q2/uoBz2GFg=";
+    hash = "sha256-jpXsvr2HnfMCJh851oS+IiQLSmL9C1bnaG6IPSq5xrA=";
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'DESTINATION /usr/lib/systemd' 'DESTINATION ''${CMAKE_INSTALL_LIBDIR}/systemd'
+  '';
+
   strictDeps = true;
 
+  # Source has a path "systemd/usr/{libexec,lib}/...", don't break references to that
+  dontFixCmake = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
 
   buildInputs = [
+    bash
     mir
     libxkbcommon
   ];
 
+  postInstall = ''
+    substituteInPlace $out/bin/miriway-background \
+      --replace-fail 'exec swaybg' 'exec ${lib.getExe swaybg}'
+
+    substituteInPlace $out/bin/miriway-run \
+      --replace-fail 'inotifywait -qq' '${lib.getExe' inotify-tools "inotifywait"} -qq'
+  '';
+
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
     providedSessions = [ "miriway" ];
