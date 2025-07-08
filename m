From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fetchhg: use extendMkDerivation
Date: Tue, 08 Jul 2025 17:23:16 +0000
Message-ID: <423539.patch.5e7cb7d97627@nixpkgs.nixlore.dev>
In-Reply-To: <423539@nixpkgs.nixlore.dev>
References: <423539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423539/commits/5e7cb7d97627ce86bd63f34aefb1a27a5bd98c08
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchhg/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchhg/default.nix b/pkgs/build-support/fetchhg/default.nix
index 48255b984aca..4c8a8f312929 100644
--- a/pkgs/build-support/fetchhg/default.nix
+++ b/pkgs/build-support/fetchhg/default.nix
@@ -3,6 +3,12 @@
   stdenvNoCC,
   mercurial,
 }:
+
+lib.extendMkDerivation {
+  constructDrv = stdenvNoCC.mkDerivation;
+
+  extendDrvArgs =
+    finalAttrs:
 {
   name ? null,
   url,
@@ -12,9 +18,8 @@
   fetchSubrepos ? false,
   preferLocalBuild ? true,
 }:
-
   # TODO: statically check if mercurial as the https support if the url starts with https.
-  stdenvNoCC.mkDerivation {
+  {
     name = "hg-archive" + (lib.optionalString (name != null) "-${name}");
     builder = ./builder.sh;
     nativeBuildInputs = [ mercurial ];
@@ -40,4 +45,8 @@
 
     inherit url rev;
     inherit preferLocalBuild;
-  }
+  };
+
+  # No ellipsis
+  inheritFunctionArgs = false;
+}
