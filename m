From: "Peter Waller" <p@pwaller.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hello-cpp: init
Date: Fri, 05 Jul 2024 21:31:27 +0000
Message-ID: <324905.patch.f2603c72fbdd@nixpkgs.nixlore.dev>
In-Reply-To: <324905@nixpkgs.nixlore.dev>
References: <324905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324905/commits/f2603c72fbdd1007ee804ac39db50c7bf8728d5e
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposal: a trivial hello-cpp to complement gnu hello, testing C++ and
cmake infrastructure.

This is intended to assist with testing exotic stdenvs such as the one
used in pkgsLLVM, requiring no additional dependencies to get a quick
test that the compiler and cmake are working as intended as a basic
level.

There does already exist tests.cc-wrapper, but this does not produce any
outputs, and sometimes it is useful to have a quick test that something
builds. It's also useful to be able to inspect the outputs to look at
references and so forth.

Signed-off-by: Peter Waller <p@pwaller.net>
---
 pkgs/by-name/he/hello-cpp/package.nix        | 18 ++++++++++++++++++
 pkgs/by-name/he/hello-cpp/src/CMakeLists.txt |  6 ++++++
 pkgs/by-name/he/hello-cpp/src/main.cpp       |  6 ++++++
 3 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/he/hello-cpp/package.nix
 create mode 100644 pkgs/by-name/he/hello-cpp/src/CMakeLists.txt
 create mode 100644 pkgs/by-name/he/hello-cpp/src/main.cpp

diff --git a/pkgs/by-name/he/hello-cpp/package.nix b/pkgs/by-name/he/hello-cpp/package.nix
new file mode 100644
index 000000000000..a8313a66cc77
--- /dev/null
+++ b/pkgs/by-name/he/hello-cpp/package.nix
@@ -0,0 +1,18 @@
+{
+  cmake,
+  lib,
+  ninja,
+  stdenv,
+}:
+
+stdenv.mkDerivation {
+  name = "hello-cpp";
+  src = ./src;
+  nativeBuildInputs = [ cmake ninja ];
+  meta = {
+    description = "Basic sanity check that C++ and cmake infrastructure are working";
+    platforms = lib.platforms.all;
+    maintainers = stdenv.meta.maintainers or [];
+    mainProgram = "hello-cpp";
+  };
+}
diff --git a/pkgs/by-name/he/hello-cpp/src/CMakeLists.txt b/pkgs/by-name/he/hello-cpp/src/CMakeLists.txt
new file mode 100644
index 000000000000..b7bddfdefd0a
--- /dev/null
+++ b/pkgs/by-name/he/hello-cpp/src/CMakeLists.txt
@@ -0,0 +1,6 @@
+cmake_minimum_required(VERSION 3.10)
+project(hello-cpp)
+
+add_executable(hello-cpp main.cpp)
+
+install(TARGETS hello-cpp)
diff --git a/pkgs/by-name/he/hello-cpp/src/main.cpp b/pkgs/by-name/he/hello-cpp/src/main.cpp
new file mode 100644
index 000000000000..5c887e112046
--- /dev/null
+++ b/pkgs/by-name/he/hello-cpp/src/main.cpp
@@ -0,0 +1,6 @@
+#include <iostream>
+
+int main(int argc, char *argv[]) {
+    std::cout << "Hello, C++\n";
+    return 0;
+}
