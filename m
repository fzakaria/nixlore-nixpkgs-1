From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/74] microcdr: init at 2.0.1
Date: Fri, 30 May 2025 06:59:51 +0000
Message-ID: <412266.patch.6c44f39dbbfa@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/6c44f39dbbfab106f3a04ee20417d9b2a210115c
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Standalone package for eProsima's Micro CDR serialization library,
built with UCDR_SUPERBUILD/UCDR_ISOLATED_INSTALL off to skip
upstream's nested ExternalProject_Add re-invocation and install to
the standard FHS layout find_package() consumers (such as
micro-xrce-dds-client) expect. Needed so micro-xrce-dds-client
doesn't have to vendor+rebuild it via its own superbuild.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/mi/microcdr/package.nix | 47 ++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/mi/microcdr/package.nix

diff --git a/pkgs/by-name/mi/microcdr/package.nix b/pkgs/by-name/mi/microcdr/package.nix
new file mode 100644
index 000000000000..8a6037acaa98
--- /dev/null
+++ b/pkgs/by-name/mi/microcdr/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "microcdr";
+  version = "2.0.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  separateDebugInfo = true;
+
+  src = fetchFromGitHub {
+    owner = "eProsima";
+    repo = "Micro-CDR";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-X5kE8dMpwXL2hzpT6vY+BHa70Fw21z++vs8nVARpxNk=";
+  };
+
+  # UCDR_SUPERBUILD defaults on and would otherwise just return() early and
+  # delegate to cmake/SuperBuild.cmake, which only re-invokes this same
+  # CMakeLists.txt (with UCDR_SUPERBUILD off) in a nested ExternalProject_Add
+  # - skip straight to the real build. UCDR_ISOLATED_INSTALL defaults on and
+  # installs under $out/microcdr-${version} instead of the standard FHS
+  # layout find_package() consumers (such as micro-xrce-dds-client) expect
+  # on CMAKE_PREFIX_PATH.
+  cmakeFlags = [
+    (lib.cmakeBool "UCDR_SUPERBUILD" false)
+    (lib.cmakeBool "UCDR_ISOLATED_INSTALL" false)
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Portable C library for CDR serialization aimed at embedded and constrained devices";
+    homepage = "https://github.com/eProsima/Micro-CDR";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+})
