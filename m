From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_18: fix build with python312
Date: Wed, 03 Jul 2024 15:12:17 +0000
Message-ID: <324362.patch.1cf4174921cd@nixpkgs.nixlore.dev>
In-Reply-To: <324362@nixpkgs.nixlore.dev>
References: <324362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324362/commits/1cf4174921cd23a927936795a77dc7cd5cce4af5
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web/nodejs/python312-v18-patches.nix      | 33 +++++++++++++++++++
 pkgs/development/web/nodejs/v18.nix           | 10 ++++--
 2 files changed, 40 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/web/nodejs/python312-v18-patches.nix

diff --git a/pkgs/development/web/nodejs/python312-v18-patches.nix b/pkgs/development/web/nodejs/python312-v18-patches.nix
new file mode 100644
index 000000000000..c22961cccf66
--- /dev/null
+++ b/pkgs/development/web/nodejs/python312-v18-patches.nix
@@ -0,0 +1,33 @@
+{ fetchpatch2, buildPackages }:
+[
+  (fetchpatch2 {
+    # Fix build with Python 3.12.
+    # https://github.com/nodejs/node/pull/50582
+    url = "https://github.com/nodejs/node/commit/95534ad82f4e33f53fd50efe633d43f8da70cba6.patch";
+    hash = "sha256-7WRYed2dzOhKhHxsIO7Qv/D1VMJkfUlsyhVVMOBfpTM=";
+  })
+  (fetchpatch2 {
+    # Fix GYP compatibility with Python 3.12.
+    # https://github.com/nodejs/gyp-next/pull/201
+    url = "https://github.com/nodejs/gyp-next/commit/874233e19748f584f73461d636d4ae9f86a88c7b.patch";
+    hash = "sha256-kNDTXEsBJ3KvXnW0Pns5znoxECOSzACAxXYr60j+C0U=";
+    stripLen = 1;
+    extraPrefix = "tools/gyp/";
+    includes = [ "tools/gyp/pylib/gyp/input.py" ];
+  })
+  (fetchpatch2 {
+    # Vendor packaging in GYP for Python 3.12.
+    # https://github.com/nodejs/gyp-next/pull/214
+    url = "https://github.com/nodejs/gyp-next/commit/004c0b0342fd470c9249d1a0f84f7032cd5c8241.patch";
+    hash = "sha256-9Pc2Y3staNq3Cz2b6KTNl9W1RJtBKfG+jjpD0yoRJco=";
+    includes = [ "pylib/*" ];
+    # fetchpatch gets confused by new files and adds extraPrefix to /dev/null
+    # placeholder for the old paths. As a workaround, manually set prefix only
+    # for the new paths. Also note that currently fetchpatch is not using
+    # nativeBuildInputs. See also https://github.com/NixOS/nixpkgs/pull/323824
+    postFetch = ''
+      ${buildPackages.patchutils_0_4_2}/bin/filterdiff --strip=1 --addnewprefix=b/tools/gyp/ -- "$out" >"$tmpfile"
+      mv -- "$tmpfile" "$out"
+    '';
+  })
+]
diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
index 3a0b77c904c2..5b4f4a1a2819 100644
--- a/pkgs/development/web/nodejs/v18.nix
+++ b/pkgs/development/web/nodejs/v18.nix
@@ -1,4 +1,4 @@
-{ callPackage, lib, overrideCC, pkgs, buildPackages, openssl, python311, fetchpatch2, enableNpm ? true }:
+{ callPackage, lib, overrideCC, pkgs, buildPackages, openssl, python3, fetchpatch2, enableNpm ? true }:
 
 let
   # Clang 16+ cannot build Node v18 due to -Wenum-constexpr-conversion errors.
@@ -14,8 +14,10 @@ let
     inherit openssl;
     stdenv = ensureCompatibleCC pkgs;
     buildPackages = buildPackages // { stdenv = ensureCompatibleCC buildPackages; };
-    python = python311;
+    python = python3;
   };
+
+  python312Patches = callPackage ./python312-v18-patches.nix { };
 in
 buildNodejs {
   inherit enableNpm;
@@ -30,8 +32,10 @@ buildNodejs {
     ./use-correct-env-in-tests.patch
     ./v18-openssl-3.0.14.patch
     (fetchpatch2 {
+      # build: add --skip-tests to test-ci-js target
+      # https://github.com/nodejs/node/pull/53105
       url = "https://github.com/nodejs/node/commit/534c122de166cb6464b489f3e6a9a544ceb1c913.patch";
       hash = "sha256-4q4LFsq4yU1xRwNsM1sJoNVphJCnxaVe2IyL6AeHJ/I=";
     })
-  ];
+  ] ++ python312Patches;
 }
