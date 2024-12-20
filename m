From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] sailfish-access-control: init at 0.0.12
Date: Fri, 20 Dec 2024 22:51:59 +0000
Message-ID: <366949.patch.591778edf6af@nixpkgs.nixlore.dev>
In-Reply-To: <366949@nixpkgs.nixlore.dev>
References: <366949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366949/commits/591778edf6af722ab4da96b5dcf22c7e326bfa4f
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sa/sailfish-access-control/package.nix    | 77 +++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/sa/sailfish-access-control/package.nix

diff --git a/pkgs/by-name/sa/sailfish-access-control/package.nix b/pkgs/by-name/sa/sailfish-access-control/package.nix
new file mode 100644
index 000000000000..064739584669
--- /dev/null
+++ b/pkgs/by-name/sa/sailfish-access-control/package.nix
@@ -0,0 +1,77 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  testers,
+  glib,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sailfish-access-control";
+  version = "0.0.12";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "sailfishos";
+    repo = "sailfish-access-control";
+    tag = finalAttrs.version;
+    hash = "sha256-3gZUz6MZ/dZ1ntPmU89vEoLJ3zPE6Tax/YHw7/MwNCI=";
+  };
+
+  # sourceRoot breaks patches
+  preConfigure = ''
+    cd glib
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+  ];
+
+  makeFlags = [
+    "VERSION=${finalAttrs.version}"
+  ];
+
+  installFlags = [
+    "ROOT="
+    "PREFIX=${placeholder "out"}"
+    "INCDIR=${placeholder "dev"}/include/sailfishaccesscontrol"
+  ];
+
+  passthru = {
+    updateScript = gitUpdater { };
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
+  };
+
+  meta = {
+    description = "Thin wrapper on top of pwd.h and grp.h of glibc";
+    longDescription = ''
+      This package provides a thin wrapper library on top of the getuid, getpwuid, getgrouplist, and friends.
+      Checking whether a user belongs to a group should be done via this Sailfish Access Control library.
+
+      This will make it easier to fix for instance rerentrancy issues.
+    '';
+    homepage = "https://github.com/sailfishos/sailfish-access-control";
+    changelog = "https://github.com/sailfishos/sailfish-access-control/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = lib.teams.lomiri.members;
+    platforms = lib.platforms.linux;
+    pkgConfigModules = [
+      "sailfishaccesscontrol"
+    ];
+  };
+})
