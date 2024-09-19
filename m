From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsrm: init at 0-unstable-2020-11-05
Date: Thu, 19 Sep 2024 18:20:37 +0000
Message-ID: <343085.patch.67f4b8f4ac9b@nixpkgs.nixlore.dev>
In-Reply-To: <343085@nixpkgs.nixlore.dev>
References: <343085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343085/commits/67f4b8f4ac9b23f54885164f8187d6d80f2cf6ef
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsrm/package.nix | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/li/libsrm/package.nix

diff --git a/pkgs/by-name/li/libsrm/package.nix b/pkgs/by-name/li/libsrm/package.nix
new file mode 100644
index 000000000000..57debd9d4f4d
--- /dev/null
+++ b/pkgs/by-name/li/libsrm/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  name = "libsrm";
+  version = "0-unstable-2020-11-05";
+
+  src = fetchFromGitHub {
+    owner = "ka-petrov";
+    repo = "LibSRM";
+    rev = "7db2df68147ea07c93be0973fb04da7e4bbdaa11";
+    hash = "sha256-FYKlu9MqXjVr6eiHYOPsypypXmQtC8mlfCf0G9Lbt94=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/libsrm";
+
+  postPatch = ''
+    echo "install(TARGETS srm DESTINATION lib)" >> CMakeLists.txt
+    echo "install(TARGETS srm_test DESTINATION bin)" >> CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "C++ implementation of the statistical region merging algorithm";
+    homepage = "https://github.com/ka-petrov/LibSRM";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+})
