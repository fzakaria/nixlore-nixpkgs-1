From: "abalu" <abalu@greenkeypartners.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] prometheus-cpp-lite: Init at 2023-04-13
Date: Thu, 01 Aug 2024 18:12:45 +0000
Message-ID: <331575.patch.5c8515bee1df@nixpkgs.nixlore.dev>
In-Reply-To: <331575@nixpkgs.nixlore.dev>
References: <331575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331575/commits/5c8515bee1dfa6dd1192b700363ee4d294534d0e
X-GitHub-Login: asishbalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-cpp-lite/package.nix        | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-cpp-lite/package.nix

diff --git a/pkgs/by-name/pr/prometheus-cpp-lite/package.nix b/pkgs/by-name/pr/prometheus-cpp-lite/package.nix
new file mode 100644
index 000000000000..b859be07d592
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-cpp-lite/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+
+  fetchFromGitHub,
+  fetchpatch,
+
+  cmake,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = finalAttrs.src.repo;
+  version = "2023-04-13";
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/biaks/prometheus-cpp-lite/commit/1a9794155be9e76397ebd359baf9a8d1853d90b2.patch";
+      hash = "sha256-DIAwpvYKuf3vjk0upnYKqrx+o2pgYzn7yaGNCjdMehs";
+    })
+  ];
+
+  src = fetchFromGitHub {
+    owner = "biaks";
+    repo = "prometheus-cpp-lite";
+    rev = "48d09c45ee6deb90e02579b03037740e1c01fd27";
+    hash = "sha256-XplbP4wHxK9z8Q5fOnaiL7vzXBaZTJyo/tmXUJN/mb4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
+
+  doCheck = true;
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = ''
+      C++ header-only prometheus client library for quickly and easily adding metric (and profiling) functionality to C++ projects.
+    '';
+    # TODO maintainer, nix@greenkeypartners.io?
+  };
+})
