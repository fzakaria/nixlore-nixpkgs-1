From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] optee-client: init at 3.21.0
Date: Fri, 06 Dec 2024 02:57:59 +0000
Message-ID: <362293.patch.464947e1a2dd@nixpkgs.nixlore.dev>
In-Reply-To: <362293@nixpkgs.nixlore.dev>
References: <362293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362293/commits/464947e1a2ddb58d957e6cd600d7e976ccd69698
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OP-TEE client provides libraries, headers, and a userspace supplicant
for interacting with OP-TEE OS, a trusted execution environment for ARM.
---
 pkgs/misc/optee-client/default.nix | 56 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/misc/optee-client/default.nix

diff --git a/pkgs/misc/optee-client/default.nix b/pkgs/misc/optee-client/default.nix
new file mode 100644
index 000000000000..d811f470b4b3
--- /dev/null
+++ b/pkgs/misc/optee-client/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, which
+, pkg-config
+, libuuid
+}:
+
+stdenv.mkDerivation rec {
+  pname = "optee-client";
+  version = "3.21.0";
+
+  src = fetchFromGitHub {
+    owner = "OP-TEE";
+    repo = "optee_client";
+    rev = version;
+    hash = "sha256-kRV2nDpmJQ8lMw50GL/fnfxM8Xi3uMutv+8urIww+gk=";
+  };
+
+  outputs = [ "out" "lib" "dev" ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ which pkg-config ];
+  buildInputs = [ libuuid ];
+
+  makeFlags = [
+    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+    "DESTDIR=$(out)"
+    "SBINDIR=/bin"
+    "INCLUDEDIR=/include"
+    "LIBDIR=/lib"
+  ] ++
+  # If we are not a static build, change default optee config to use paths that
+  # will work well with NixOS.
+  lib.optionals (!stdenv.hostPlatform.isStatic) [
+    "CFG_TEE_CLIENT_LOAD_PATH=/run/current-system/sw/lib"
+    "CFG_TEE_PLUGIN_LOAD_PATH=/run/current-system/sw/lib/tee-supplicant/plugins"
+    "CFG_TEE_FS_PARENT_PATH=/var/lib/tee"
+  ];
+
+  preFixup = ''
+    mkdir -p $lib $dev
+    mv $out/lib $lib
+    mv $out/include $dev
+  '';
+
+  meta = with lib; {
+    description = "Normal world client for OPTEE OS";
+    homepage = "https://github.com/OP-TEE/optee_client";
+    changelog = "https://github.com/OP-TEE/optee_client/releases/tag/${version}";
+    license = licenses.bsd2;
+    maintainers = [ maintainers.jmbaur ];
+    platforms = [ "aarch64-linux" "armv7l-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7748ec44227..76ae6887771e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8395,6 +8395,8 @@ with pkgs;
     libiberty_static = libiberty.override { staticBuild = true; };
   };
 
+  optee-client = callPackage ../misc/optee-client { };
+
   pactorio = callPackage ../development/tools/pactorio {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
