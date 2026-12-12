From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] n3: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:36:38 +0000
Message-ID: <601193.patch.e9ea15b2ae85@nixpkgs.nixlore.dev>
In-Reply-To: <601193@nixpkgs.nixlore.dev>
References: <601193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601193/commits/e9ea15b2ae85fb1966e0b6f94d8342ac6cfacc2d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n3/n3/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/n3/n3/package.nix b/pkgs/by-name/n3/n3/package.nix
index 2af703321113..286cb1934113 100644
--- a/pkgs/by-name/n3/n3/package.nix
+++ b/pkgs/by-name/n3/n3/package.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation {
     hash = "sha256-iA2dMOc+dlraT44zITrvOLIaJ3iH4a/fU5aS/YzIEGQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     makeWrapper
@@ -39,6 +42,7 @@ stdenv.mkDerivation {
     "-DLIBMINC_DIR=${libminc}/lib/cmake"
     "-DEBTKS_DIR=${ebtks}/lib/"
     "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
+    "-DPERL_EXECUTABLE=${lib.getExe perlPackages.perl}"
   ];
 
   postFixup = ''
