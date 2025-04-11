From: "Dominic Delabruere" <ddelabru@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] netmdplusplus: init at 1.0.3
Date: Fri, 11 Apr 2025 20:13:57 +0000
Message-ID: <398002.patch.31f974a196be@nixpkgs.nixlore.dev>
In-Reply-To: <398002@nixpkgs.nixlore.dev>
References: <398002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398002/commits/31f974a196be53e40f53b86c2cee5b41e929189d
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netmdplusplus/package.nix | 52 +++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ne/netmdplusplus/package.nix

diff --git a/pkgs/by-name/ne/netmdplusplus/package.nix b/pkgs/by-name/ne/netmdplusplus/package.nix
new file mode 100644
index 000000000000..f432be8e5563
--- /dev/null
+++ b/pkgs/by-name/ne/netmdplusplus/package.nix
@@ -0,0 +1,52 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  libgpg-error,
+  libgcrypt,
+  libusb1,
+  stdenv,
+  testers,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "netmdplusplus";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "Jo2003";
+    repo = "netmd_plusplus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-niDt7q6NOhiPTGYkiOfVxPZeHJ5ErDBlgJO+HKsZ+Dk=";
+  };
+
+  buildInputs = [
+    libgcrypt
+    libgpg-error
+    libusb1
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeFlags = [
+    # https://github.com/NixOS/nixpkgs/issues/144170
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+  ];
+
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "C++ library for transferring audio to NetMD";
+    license = lib.licenses.gpl3Plus;
+    homepage = "https://github.com/Jo2003/netmd_plusplus";
+    maintainers = with lib.maintainers; [ ddelabru ];
+    pkgConfigModules = [
+      "libnetmd++"
+    ];
+    platforms = lib.platforms.all;
+  };
+})
