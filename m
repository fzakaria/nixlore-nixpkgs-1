From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openrgb: 0.9 -> 1.0rc1
Date: Thu, 13 Feb 2025 22:20:37 +0000
Message-ID: <381881.patch.303c7e526479@nixpkgs.nixlore.dev>
In-Reply-To: <381881@nixpkgs.nixlore.dev>
References: <381881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381881/commits/303c7e5264791b6ea836e470e2ec04d8b3809945
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrgb/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
index bd50541fefb5..a6f09b7a48dc 100644
--- a/pkgs/by-name/op/openrgb/package.nix
+++ b/pkgs/by-name/op/openrgb/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openrgb";
-  version = "0.9";
+  version = "1.0rc1";
 
   src = fetchFromGitLab {
     owner = "CalcProgrammer1";
     repo = "OpenRGB";
-    rev = "release_${finalAttrs.version}";
-    hash = "sha256-XBLj4EfupyeVHRc0pVI7hrXFoCNJ7ak2yO0QSfhBsGU=";
+    rev = "release_candidate_${finalAttrs.version}";
+    hash = "sha256-jKAKdja2Q8FldgnRqOdFSnr1XHCC8eC6WeIUv83e7x4=";
   };
 
   nativeBuildInputs =
@@ -45,9 +45,9 @@ stdenv.mkDerivation (finalAttrs: {
     ]);
 
   postPatch = ''
-    patchShebangs scripts/build-udev-rules.sh
     substituteInPlace scripts/build-udev-rules.sh \
-      --replace-fail /bin/chmod "${coreutils}/bin/chmod"
+      --replace-fail "/usr/bin/env" "${lib.getExe' coreutils "env"}" \
+      --replace-fail chmod "${lib.getExe' coreutils "chmod"}"
   '';
 
   doInstallCheck = true;
