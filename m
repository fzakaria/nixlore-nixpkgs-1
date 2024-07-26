From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixpkgs: Add allowUnreproducibleOptimizations option
Date: Fri, 26 Jul 2024 10:07:06 +0000
Message-ID: <330136.patch.e1dfa1543444@nixpkgs.nixlore.dev>
In-Reply-To: <330136@nixpkgs.nixlore.dev>
References: <330136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330136/commits/e1dfa15434441178acf1c6900f370593ff38c36a
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix |  3 +++
 pkgs/top-level/config.nix          | 10 ++++++++++
 2 files changed, 13 insertions(+)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 502343f01fb3..106581037c7d 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -82,6 +82,9 @@ let
   allowBroken = config.allowBroken
     || builtins.getEnv "NIXPKGS_ALLOW_BROKEN" == "1";
 
+  allowUnreproducibleOptimizations = config.allowUnreproducibleOptimizations
+    || builtins.getEnv "NIXPKGS_ALLOW_UNREPRODUCIBLE_OPTIMIZATIONS" == "1";
+
   allowUnsupportedSystem = config.allowUnsupportedSystem
     || builtins.getEnv "NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM" == "1";
 
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 67a9a60dbaea..adfb4337f323 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -116,6 +116,16 @@ let
       '';
     };
 
+    allowUnreproducibleOptimizations = mkOption {
+      type = types.bool;
+      default = false;
+      # getEnv part is in check-meta.nix
+      defaultText = literalExpression ''false || builtins.getEnv "NIXPKGS_ALLOW_UNREPRODUCIBLE_OPTIMIZATIONS" == "1"'';
+      description = ''
+        Whether to allow unreproducible optimizations.
+      '';
+    };
+
     allowUnsupportedSystem = mkOption {
       type = types.bool;
       default = false;
