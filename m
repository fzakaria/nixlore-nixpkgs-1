From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mni_autoreg: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:36:37 +0000
Message-ID: <601193.patch.e6d7e45e3096@nixpkgs.nixlore.dev>
In-Reply-To: <601193@nixpkgs.nixlore.dev>
References: <601193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601193/commits/e6d7e45e30964d16acc1cd49051ed5b6e3b6257a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mn/mni_autoreg/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mn/mni_autoreg/package.nix b/pkgs/by-name/mn/mni_autoreg/package.nix
index fe1b40ba90b1..ebfcda0562be 100644
--- a/pkgs/by-name/mn/mni_autoreg/package.nix
+++ b/pkgs/by-name/mn/mni_autoreg/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   cmake,
   makeWrapper,
   perlPackages,
@@ -19,11 +20,16 @@ stdenv.mkDerivation {
     hash = "sha256-tKCDrIHlkArF5Xv6NlSkvmNMIMDsxEf5O3ATzm6DabQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     cmake
     makeWrapper
   ];
-  buildInputs = [ libminc ];
+  buildInputs = [
+    bashNonInteractive # Shebang of make_model
+    libminc
+  ];
   propagatedBuildInputs = with perlPackages; [
     perl
     GetoptTabular
