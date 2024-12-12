From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.telephony-service: Fix NotificationInterface build issue
Date: Thu, 12 Dec 2024 12:10:30 +0000
Message-ID: <364571.patch.7d6dc6b95b04@nixpkgs.nixlore.dev>
In-Reply-To: <364571@nixpkgs.nixlore.dev>
References: <364571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364571/commits/7d6dc6b95b04b7a61828c308228aa460d63f0911
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3bac114a681f0372b50d2b0a70c77f0c13f8b9b0)
---
 .../services/telephony-service/default.nix     | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/desktops/lomiri/services/telephony-service/default.nix b/pkgs/desktops/lomiri/services/telephony-service/default.nix
index c7b3dbf27aeb..1c43a37dd4d0 100644
--- a/pkgs/desktops/lomiri/services/telephony-service/default.nix
+++ b/pkgs/desktops/lomiri/services/telephony-service/default.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   gitUpdater,
   nixosTests,
+  runCommand,
   ayatana-indicator-messages,
   bash,
   cmake,
@@ -73,6 +74,23 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.com/ubports/development/core/lomiri-telephony-service/-/commit/3a387670ed13041db069068292b1f41229e79583.patch";
       hash = "sha256-b7gxzr6Mmtogclq3hR7a/zl+816H2wmJqv3oHjUJggw=";
     })
+
+    # Remove when version > 0.5.3
+    # Patched to be compatible with pre-rename code
+    (runCommand "0004-lomiri-telephony-service-Fix-NotificationInterface-regeneration-backported.patch"
+      {
+        src = fetchpatch {
+          name = "0004-lomiri-telephony-service-Fix-NotificationInterface-regeneration.patch";
+          url = "https://gitlab.com/ubports/development/core/lomiri-telephony-service/-/commit/9533ce1a9495e5c11e9b78fc0166e903e19519b4.patch";
+          hash = "sha256-3rsZ08bz2CxKpcwYWCCd6f7gJ22v9jl7Lg7JPnWz50A=";
+        };
+      }
+      ''
+        cp $src $out
+        substituteInPlace $out \
+          --replace-fail 'lomiritelephony' 'telephony'
+      ''
+    )
   ];
 
   postPatch =
