From: "zi3m5f" <113244000+zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsfdo: init at 0.1.3
Date: Mon, 28 Oct 2024 22:40:04 +0000
Message-ID: <351990.patch.a4da81bfacf6@nixpkgs.nixlore.dev>
In-Reply-To: <351990@nixpkgs.nixlore.dev>
References: <351990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351990/commits/a4da81bfacf61703a178c37d70a4dbabf81db3d5
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsfdo/package.nix | 51 +++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/li/libsfdo/package.nix

diff --git a/pkgs/by-name/li/libsfdo/package.nix b/pkgs/by-name/li/libsfdo/package.nix
new file mode 100644
index 000000000000..2095b8a4efce
--- /dev/null
+++ b/pkgs/by-name/li/libsfdo/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  testers,
+  validatePkgConfig,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libsfdo";
+  version = "0.1.3";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "vyivel";
+    repo = "libsfdo";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-9jCfCIB07mmJ6aWQHvXaxYhEMNikUw/W1xrpmh6FKbo=";
+  };
+
+  strictDeps = true;
+  doCheck = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    validatePkgConfig
+  ];
+
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    versionCheck = true;
+  };
+
+  meta = {
+    description = "Collection of libraries which implement some of the freedesktop.org specifications";
+    homepage = "https://gitlab.freedesktop.org/vyivel/libsfdo";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.zi3m5f ];
+    pkgConfigModules = [
+      "libsfdo-basedir"
+      "libsfdo-desktop-file"
+      "libsfdo-desktop"
+      "libsfdo-icon"
+    ];
+    platforms = lib.platforms.all;
+  };
+})
