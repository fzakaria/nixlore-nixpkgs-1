From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capnproto: fix cross build of dependent packages
Date: Wed, 15 Jan 2025 10:28:24 +0000
Message-ID: <374009.patch.ea9b0bc067a5@nixpkgs.nixlore.dev>
In-Reply-To: <374009@nixpkgs.nixlore.dev>
References: <374009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374009/commits/ea9b0bc067a5d0fa6965dae431fd2715c7150714
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/capnproto/package.nix   | 12 ++++++++++++
 pkgs/by-name/ca/capnproto/setup-hook.sh |  8 ++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/ca/capnproto/setup-hook.sh

diff --git a/pkgs/by-name/ca/capnproto/package.nix b/pkgs/by-name/ca/capnproto/package.nix
index c32231997e7d..1e2a4d4d96fa 100644
--- a/pkgs/by-name/ca/capnproto/package.nix
+++ b/pkgs/by-name/ca/capnproto/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
   stdenv,
+  buildPackages,
   fetchFromGitHub,
+  makeSetupHook,
   cmake,
   openssl,
   zlib,
@@ -20,6 +22,16 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake ];
+
+  propagatedNativeBuildInputs = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    (makeSetupHook {
+      name = "capnproto-setup-hook";
+      substitutions = {
+        build_capnp = buildPackages.capnproto;
+      };
+    } ./setup-hook.sh)
+  ];
+
   propagatedBuildInputs = [
     openssl
     zlib
diff --git a/pkgs/by-name/ca/capnproto/setup-hook.sh b/pkgs/by-name/ca/capnproto/setup-hook.sh
new file mode 100644
index 000000000000..a78fc9d0d59b
--- /dev/null
+++ b/pkgs/by-name/ca/capnproto/setup-hook.sh
@@ -0,0 +1,8 @@
+CapnProtoCMakeFlags() {
+  cmakeFlagsArray+=(
+    -DCAPNP_EXECUTABLE="@build_capnp@/bin/capnp"
+    -DCAPNPC_CXX_EXECUTABLE="@build_capnp@/bin/capnpc-c++"
+  )
+}
+
+preConfigureHooks+=(CapnProtoCMakeFlags)
