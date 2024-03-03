From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.uamqp: add patches for CVE-2024-25110 & CVE-2024-27099
Date: Sun, 03 Mar 2024 22:03:14 +0000
Message-ID: <293099.patch.7003e1f66c44@nixpkgs.nixlore.dev>
In-Reply-To: <293099@nixpkgs.nixlore.dev>
References: <293099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293099/commits/7003e1f66c4497e5ceb68f93b03dcc20cab85dcc
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5b1f8af2180df3a70b192352d776d769b94b7020,
modified)
---
 .../1.6.5-CVE-2024-25110.prerequisite.patch   | 26 +++++++++++++++++++
 .../python-modules/uamqp/default.nix          | 18 +++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/uamqp/1.6.5-CVE-2024-25110.prerequisite.patch

diff --git a/pkgs/development/python-modules/uamqp/1.6.5-CVE-2024-25110.prerequisite.patch b/pkgs/development/python-modules/uamqp/1.6.5-CVE-2024-25110.prerequisite.patch
new file mode 100644
index 000000000000..5662c337066a
--- /dev/null
+++ b/pkgs/development/python-modules/uamqp/1.6.5-CVE-2024-25110.prerequisite.patch
@@ -0,0 +1,26 @@
+Extracted from
+https://github.com/Azure/azure-c-shared-utility/commit/7ddf017f1c08a82688baf08cbe6111ae38e297b8
+(yes, we're two vendored dependencies in at this point) and included
+in-tree because fetchpatch has trouble using extraPrefix with newly
+created files
+
+--- /dev/null
++++ b/src/vendor/azure-uamqp-c/deps/azure-c-shared-utility/inc/azure_c_shared_utility/safe_math.h
+@@ -0,0 +1,17 @@
++// Copyright (c) Microsoft. All rights reserved.
++// Licensed under the MIT license. See LICENSE file in the project root for full license information.
++
++#ifndef SAFE_MATH_H
++#define SAFE_MATH_H
++
++#ifndef SIZE_MAX
++#define SIZE_MAX ((size_t)((size_t)~(size_t)0))
++#endif
++
++#define safe_add_size_t(a, b) ((((size_t)(a)) < ((size_t)(SIZE_MAX - ((size_t)(b))))) ? ((size_t)(a) + (size_t)(b)) : SIZE_MAX)
++
++#define safe_subtract_size_t(a, b) (((a) >= (b)) ? ((size_t)(a) - (size_t)(b)) : SIZE_MAX)
++
++#define safe_multiply_size_t(a, b) (((a) == 0 || (b) == 0) ? 0 : (((SIZE_MAX / (size_t)(a)) >= (size_t)(b)) ? (size_t)(a) * (size_t)(b) : SIZE_MAX))
++
++#endif // SAFE_MATH_H
diff --git a/pkgs/development/python-modules/uamqp/default.nix b/pkgs/development/python-modules/uamqp/default.nix
index d357b8943b16..61494717ff5a 100644
--- a/pkgs/development/python-modules/uamqp/default.nix
+++ b/pkgs/development/python-modules/uamqp/default.nix
@@ -36,6 +36,24 @@ buildPythonPackage rec {
       extraPrefix = "src/vendor/azure-uamqp-c/";
       hash = "sha256-9o3TNKFeJvZRZeS6qo2Zl+JVFrrqAGYWDQbusz4Ou+g=";
     })
+    ./1.6.5-CVE-2024-25110.prerequisite.patch
+    (fetchpatch {
+      name = "CVE-2024-25110-part-1.patch";
+      url = "https://github.com/Azure/azure-uamqp-c/commit/30865c9ccedaa32ddb036e87a8ebb52c3f18f695.patch";
+      stripLen = 1;
+      extraPrefix = "src/vendor/azure-uamqp-c/";
+      hash = "sha256-igzZqTLUUyuNcpCUbYHI4RXmWxg+7EC/yyD4DBurR2M=";
+    })
+    (fetchpatch {
+      name = "CVE-2024-27099.patch";
+      url = "https://github.com/Azure/azure-uamqp-c/commit/2ca42b6e4e098af2d17e487814a91d05f6ae4987.patch";
+      stripLen = 1;
+      extraPrefix = "src/vendor/azure-uamqp-c/";
+      # other files are just tests which aren't run from the python
+      # builder anyway
+      includes = [ "src/vendor/azure-uamqp-c/src/link.c" ];
+      hash = "sha256-EqDfG1xAz5CG8MssSSrz8Yrje5qwF8ri1Kdw+UUu5ms=";
+    })
     # Fix incompatible function pointer conversion error with clang 16.
     ./clang-fix-incompatible-function-pointer-conversion.patch
   ];
