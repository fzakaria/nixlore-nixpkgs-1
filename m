From: "Daniel Poelzleithner" <poelzleithner@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpp-redis: init at 4.3.1
Date: Wed, 20 Dec 2023 23:27:40 +0000
Message-ID: <275738.patch.d5b20477d301@nixpkgs.nixlore.dev>
In-Reply-To: <275738@nixpkgs.nixlore.dev>
References: <275738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275738/commits/d5b20477d3018ba8651af021d4862e2af2119ff6
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cp/cpp-redis/01-fix-sleep_for.patch       | 12 ++++++
 pkgs/by-name/cp/cpp-redis/package.nix         | 38 +++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/cp/cpp-redis/01-fix-sleep_for.patch
 create mode 100644 pkgs/by-name/cp/cpp-redis/package.nix

diff --git a/pkgs/by-name/cp/cpp-redis/01-fix-sleep_for.patch b/pkgs/by-name/cp/cpp-redis/01-fix-sleep_for.patch
new file mode 100644
index 000000000000..54bc953f3a96
--- /dev/null
+++ b/pkgs/by-name/cp/cpp-redis/01-fix-sleep_for.patch
@@ -0,0 +1,12 @@
+diff --git a/sources/core/client.cpp b/sources/core/client.cpp
+index 7ea20e2..c5d2c40 100644
+--- a/sources/core/client.cpp
++++ b/sources/core/client.cpp
+@@ -23,6 +23,7 @@
+ #include <cpp_redis/core/client.hpp>
+ #include <cpp_redis/misc/error.hpp>
+ #include <cpp_redis/misc/macro.hpp>
++#include <thread>
+ 
+ namespace cpp_redis {
+ 
diff --git a/pkgs/by-name/cp/cpp-redis/package.nix b/pkgs/by-name/cp/cpp-redis/package.nix
new file mode 100644
index 000000000000..6fc1e5b7c1e3
--- /dev/null
+++ b/pkgs/by-name/cp/cpp-redis/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cpp-redis";
+  version = "4.3.1";
+
+  src = fetchFromGitHub {
+    owner = "cpp-redis";
+    repo = "cpp_redis";
+    rev = version;
+    hash = "sha256-dLAnxgldylWWKO3WIyx+F7ylOpRH+0nD7NZjWSOxuwQ=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  CFLAGS = "-D_GLIBCXX_USE_NANOSLEEP";
+  patches = [
+    ./01-fix-sleep_for.patch
+  ];
+
+  meta = with lib; {
+    description = "C++11 Lightweight Redis client: async, thread-safe, no dependency, pipelining, multi-platform";
+    homepage = "https://github.com/cpp-redis/cpp_redis";
+    changelog = "https://github.com/cpp-redis/cpp_redis/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ poelzi ];
+    platforms = platforms.all;
+  };
+}
