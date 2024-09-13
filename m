From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-gpu-tools: backport fix for musl 1.2.5
Date: Fri, 13 Sep 2024 12:21:04 +0000
Message-ID: <341576.patch.7cb4a530c023@nixpkgs.nixlore.dev>
In-Reply-To: <341576@nixpkgs.nixlore.dev>
References: <341576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341576/commits/7cb4a530c0237e05ad71bb749d5c999c0083072a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/intel-gpu-tools/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/tools/misc/intel-gpu-tools/default.nix b/pkgs/development/tools/misc/intel-gpu-tools/default.nix
index 63cb5f676539..7c26da46b203 100644
--- a/pkgs/development/tools/misc/intel-gpu-tools/default.nix
+++ b/pkgs/development/tools/misc/intel-gpu-tools/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitLab
+, fetchpatch
 
 # build time
 , bison
@@ -52,6 +53,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-t6DeFmIgTomMNwE53n5JicnvuCd/QfpNYWCdwPwc30E=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "basename.patch";
+      url = "https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/604dec781ef283885f65968358bd9ae88c5193c3.patch";
+      hash = "sha256-zU6U9uuTDvuADVYmT9sMYA85Xgtvqgy378LvWFDVEJw=";
+    })
+  ];
+
   nativeBuildInputs = [
     bison
     docbook_xsl
