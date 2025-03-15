From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] poco: disable flaky tests
Date: Sat, 15 Mar 2025 14:41:10 +0000
Message-ID: <390150.patch.2a8e772fb192@nixpkgs.nixlore.dev>
In-Reply-To: <390150@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150/commits/2a8e772fb192678b22c7afba4eb4851fa9a3d3a2
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests have proven flaky in the nixpkgs ci.

Likely because nix build boxes are constantly under very high load, and
thus take longer than expected for sleep calls, which is what all of
these tests try to do.
---
 pkgs/by-name/po/poco/disable-flaky-tests.patch | 18 ++++++++++++++++++
 pkgs/by-name/po/poco/package.nix               |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/po/poco/disable-flaky-tests.patch

diff --git a/pkgs/by-name/po/poco/disable-flaky-tests.patch b/pkgs/by-name/po/poco/disable-flaky-tests.patch
new file mode 100644
index 000000000000..4f3b6ca5833e
--- /dev/null
+++ b/pkgs/by-name/po/poco/disable-flaky-tests.patch
@@ -0,0 +1,18 @@
+diff --git a/Foundation/testsuite/src/ExpireLRUCacheTest.cpp b/Foundation/testsuite/src/ExpireLRUCacheTest.cpp
+--- a/Foundation/testsuite/src/ExpireLRUCacheTest.cpp
++++ b/Foundation/testsuite/src/ExpireLRUCacheTest.cpp
+@@ -336 +336 @@
+-	CppUnit_addTest(pSuite, ExpireLRUCacheTest, testExpireN);
++	// CppUnit_addTest(pSuite, ExpireLRUCacheTest, testExpireN);
+diff --git a/Foundation/testsuite/src/TimestampTest.cpp b/Foundation/testsuite/src/TimestampTest.cpp
+--- a/Foundation/testsuite/src/TimestampTest.cpp
++++ b/Foundation/testsuite/src/TimestampTest.cpp
+@@ -97 +97 @@
+-	CppUnit_addTest(pSuite, TimestampTest, testTimestamp);
++	// CppUnit_addTest(pSuite, TimestampTest, testTimestamp);
+diff --git a/Foundation/testsuite/src/UniqueExpireCacheTest.cpp b/Foundation/testsuite/src/UniqueExpireCacheTest.cpp
+--- a/Foundation/testsuite/src/UniqueExpireCacheTest.cpp
++++ b/Foundation/testsuite/src/UniqueExpireCacheTest.cpp
+@@ -248 +248 @@
+-	CppUnit_addTest(pSuite, UniqueExpireCacheTest, testExpireN);
++	// CppUnit_addTest(pSuite, UniqueExpireCacheTest, testExpireN);
diff --git a/pkgs/by-name/po/poco/package.nix b/pkgs/by-name/po/poco/package.nix
index 170b24375eec..9970457c249b 100644
--- a/pkgs/by-name/po/poco/package.nix
+++ b/pkgs/by-name/po/poco/package.nix
@@ -85,6 +85,8 @@ stdenv.mkDerivation rec {
         url = "https://patch-diff.githubusercontent.com/raw/pocoproject/poco/pull/4879.patch";
         hash = "sha256-VFWuRuf0GPYFp43WKI8utl+agP+7a5biLg7m64EMnVo=";
       })
+      # https://github.com/pocoproject/poco/issues/4977
+      ./disable-flaky-tests.patch
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       ./disable-broken-tests-darwin.patch
