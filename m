From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] nixos-option: enable performance lint
Date: Wed, 13 Nov 2024 20:35:29 +0000
Message-ID: <355748.patch.c3e48526e0a5@nixpkgs.nixlore.dev>
In-Reply-To: <355748@nixpkgs.nixlore.dev>
References: <355748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355748/commits/c3e48526e0a53207f6421838c89d099f5d711a42
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixos-option/.clang-tidy         | 2 +-
 pkgs/tools/nix/nixos-option/src/nixos-option.cc | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/nix/nixos-option/.clang-tidy b/pkgs/tools/nix/nixos-option/.clang-tidy
index b66579e5c0bc..cdc32d73afdf 100644
--- a/pkgs/tools/nix/nixos-option/.clang-tidy
+++ b/pkgs/tools/nix/nixos-option/.clang-tidy
@@ -4,8 +4,8 @@ Checks:
 - bugprone-*
 # don't find them too problematic
 - -bugprone-easily-swappable-parameters
+- performance-*
 # TODO
-#  - performance-*
 #  - modernize-*
 #  - readability-*
 #  - misc-*
diff --git a/pkgs/tools/nix/nixos-option/src/nixos-option.cc b/pkgs/tools/nix/nixos-option/src/nixos-option.cc
index 0c8a0be72329..cc285b0d24ad 100644
--- a/pkgs/tools/nix/nixos-option/src/nixos-option.cc
+++ b/pkgs/tools/nix/nixos-option/src/nixos-option.cc
@@ -1,4 +1,5 @@
 #include <cstddef>
+#include <cstdint>
 #include <exception>
 #include <functional>
 #include <iostream>
@@ -69,7 +70,7 @@ class Out
     class Separator
     {};
     const static Separator sep;
-    enum LinePolicy
+    enum LinePolicy : std::uint8_t
     {
         ONE_LINE,
         MULTI_LINE
@@ -504,7 +505,7 @@ void printRecursive(Context & ctx, Out & out, const std::string & path)
             mapConfigValuesInOption(
                 [&ctx, &out, &path](const std::string & configPath, std::variant<Value, std::exception_ptr> v) {
                     if (configPath.starts_with(path)) {
-                        printConfigValue(ctx, out, configPath, v);
+                        printConfigValue(ctx, out, configPath, std::move(v));
                     }
                 },
                 optionPath, ctx);
