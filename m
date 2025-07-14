From: =?utf-8?q?Jakub_Oko=C5=84ski?= <jakub@okonski.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] graalvm-oracle_24: init at 24
Date: Mon, 14 Jul 2025 06:48:12 +0000
Message-ID: <425010.patch.8127dd380775@nixpkgs.nixlore.dev>
In-Reply-To: <425010@nixpkgs.nixlore.dev>
References: <425010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425010/commits/8127dd3807752011140edbfc99ae0004e7e2747b
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/graalvm/default.nix |  3 ++-
 .../graalvm/graalvm-oracle/default.nix         | 13 ++++++++++---
 .../graalvm/graalvm-oracle/hashes.nix          | 18 ++++++++++++++++++
 3 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
index 543ffceee8dc..29af7b4a80d7 100644
--- a/pkgs/development/compilers/graalvm/default.nix
+++ b/pkgs/development/compilers/graalvm/default.nix
@@ -23,9 +23,10 @@ lib.makeScope pkgs.newScope (
 
     truffleruby = self.callPackage ./community-edition/truffleruby { };
 
+    graalvm-oracle_24 = self.callPackage ./graalvm-oracle { version = "24"; };
     graalvm-oracle_23 = self.callPackage ./graalvm-oracle { version = "23"; };
     graalvm-oracle_17 = self.callPackage ./graalvm-oracle { version = "17"; };
-    graalvm-oracle = self.graalvm-oracle_23;
+    graalvm-oracle = self.graalvm-oracle_24;
   }
   // lib.optionalAttrs config.allowAliases {
     graalvm-oracle_22 = throw "GraalVM 22 is EOL, use a newer version instead";
diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
index 2f362857a3c9..5245822bd79f 100644
--- a/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
+++ b/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
@@ -3,14 +3,21 @@
   stdenv,
   fetchurl,
   graalvmPackages,
+  onnxruntime,
   useMusl ? false,
-  version ? "23",
+  version ? "24",
 }:
 
-graalvmPackages.buildGraalvm {
+let graal = (graalvmPackages.buildGraalvm {
   inherit useMusl version;
   src = fetchurl (import ./hashes.nix).${version}.${stdenv.system};
   meta.platforms = builtins.attrNames (import ./hashes.nix).${version};
   meta.license = lib.licenses.unfree;
   pname = "graalvm-oracle";
-}
+}).overrideAttrs (prev: {
+  propagatedBuildInputs = (prev.propagatedBuildInputs or []) ++ [ onnxruntime ];
+  postFixup = (prev.postFixup or "") + ''
+    patchelf --replace-needed libonnxruntime.so.1.18.0 libonnxruntime.so.1 $out/lib/svm/profile_inference/onnx/native/libonnxruntime4j_jni.so
+  '';
+});
+in graal.overrideAttrs (prev: { passthru.home = graal; })
diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix
index ea5de7396f10..f44430a382bc 100644
--- a/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix
+++ b/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix
@@ -4,6 +4,24 @@
 # $ rg -No "(https://.+)\"" -r '$1' pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix | \
 #   parallel -k 'echo {}; nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri $(curl -s {}.sha256)'
 {
+  "24" = {
+    "aarch64-linux" = {
+      hash = "sha256-YV3zrZOA7hzFiIb7y+ifDar0oZM4JWeuYKbDoCjcg0o=";
+      url = "https://download.oracle.com/graalvm/24/archive/graalvm-jdk-24_linux-aarch64_bin.tar.gz";
+    };
+    "x86_64-linux" = {
+      hash = "sha256-rldxp7TvhAQeDZAI91SEn6sUqldGgeATDrJ2BvPfsBI=";
+      url = "https://download.oracle.com/graalvm/24/archive/graalvm-jdk-24_linux-x64_bin.tar.gz";
+    };
+    "x86_64-darwin" = {
+      hash = "sha256-TIIOuVVPNzRN2WC+nv7vmHZc5B4flYpteJrjjiXrbRk=";
+      url = "https://download.oracle.com/graalvm/24/archive/graalvm-jdk-24_macos-x64_bin.tar.gz";
+    };
+    "aarch64-darwin" = {
+      hash = "sha256-rP4hiPk9RNwP6cDe5nZe2MXMeJzj8dZiXGjohqasg6s=";
+      url = "https://download.oracle.com/graalvm/24/archive/graalvm-jdk-24_macos-aarch64_bin.tar.gz";
+    };
+  };
   "23" = {
     "aarch64-linux" = {
       hash = "sha256-VlB664/l7NWFQrPE3vEJvCXkEzKEJ0ck/HNU5pGGTwU=";
