From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dtc: fix static build
Date: Sun, 11 Aug 2024 14:25:23 +0000
Message-ID: <333923.patch.70c3f375a2d3@nixpkgs.nixlore.dev>
In-Reply-To: <333923@nixpkgs.nixlore.dev>
References: <333923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333923/commits/70c3f375a2d31ba5833c5e31d1b6c3b0631c03f8
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dtc/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/compilers/dtc/default.nix b/pkgs/development/compilers/dtc/default.nix
index 3bf938b75903..891460a32a0a 100644
--- a/pkgs/development/compilers/dtc/default.nix
+++ b/pkgs/development/compilers/dtc/default.nix
@@ -110,11 +110,23 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/NixOS/nixpkgs/pull/118700#issuecomment-885892436
     !stdenv.isDarwin &&
 
+    # tests attempt to link .so files
+    # https://github.com/dgibson/dtc/commit/dcef5f834ea34bcb9f8d0e86db1268fde52ead77
+    !stdenv.hostPlatform.isStatic &&
+
     # we must explicitly disable this here so that mesonFlags receives
     # `-Dtests=disabled`; without it meson will attempt to run
     # hostPlatform binaries during the configurePhase.
     (with stdenv; buildPlatform.canExecute hostPlatform);
 
+  strictDeps = true;
+
+  nativeCheckInputs = [ pkg-config ];
+  preCheck = ''
+    # remove on next release: https://github.com/dgibson/dtc/commit/dcef5f834ea34bcb9f8d0e86db1268fde52ead77
+    substituteInPlace ../tests/run_tests.sh --replace-fail pkg-config $PKG_CONFIG
+  '';
+
   meta = with lib; {
     description = "Device Tree Compiler";
     homepage = "https://git.kernel.org/pub/scm/utils/dtc/dtc.git";
