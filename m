From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.lomiri-schemas: 0.1.6 -> 0.1.7
Date: Wed, 22 Jan 2025 19:17:22 +0000
Message-ID: <375909.patch.2e814e77d8db@nixpkgs.nixlore.dev>
In-Reply-To: <375909@nixpkgs.nixlore.dev>
References: <375909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375909/commits/2e814e77d8db04352aa6ebdbb0b0717a9d8b9ef1
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/data/lomiri-schemas/default.nix       | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/desktops/lomiri/data/lomiri-schemas/default.nix b/pkgs/desktops/lomiri/data/lomiri-schemas/default.nix
index 11a16f224d83..dcbc3b3233da 100644
--- a/pkgs/desktops/lomiri/data/lomiri-schemas/default.nix
+++ b/pkgs/desktops/lomiri/data/lomiri-schemas/default.nix
@@ -2,7 +2,6 @@
   stdenvNoCC,
   lib,
   fetchFromGitLab,
-  fetchpatch,
   gitUpdater,
   testers,
   cmake,
@@ -15,24 +14,15 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "lomiri-schemas";
-  version = "0.1.6";
+  version = "0.1.7";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/lomiri-schemas";
-    rev = finalAttrs.version;
-    hash = "sha256-hCKsjZ2xW+Jimm8IT6E6ZaPGwXydiNTxyaHxY0gOEpg=";
+    tag = finalAttrs.version;
+    hash = "sha256-AI/tpTzhnzKygG/zgszQAmvbaM8VdU+Chs9bjd9Jx9A=";
   };
 
-  patches = [
-    # Remove when version > 0.1.6
-    (fetchpatch {
-      name = "0001-lomiri-schemas-Declare-no-compilers-needed.patch";
-      url = "https://gitlab.com/ubports/development/core/lomiri-schemas/-/commit/6eec0513d2348dcfe49ce5969a091584888a79e5.patch";
-      hash = "sha256-pbHNeP28WQ9wDdRkgsS8WY24ZKLS3G3h4gEd22DPuH8=";
-    })
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [
