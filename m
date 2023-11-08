From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cudatoolkit.stdenv: fix overriding with lib.applyToOverridable before lib.extendDerivation
Date: Wed, 08 Nov 2023 09:42:55 +0000
Message-ID: <266232.patch.1a0bf55df7fd@nixpkgs.nixlore.dev>
In-Reply-To: <266232@nixpkgs.nixlore.dev>
References: <266232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266232/commits/1a0bf55df7fd83afd844064a76116f11dd422e27
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/cudatoolkit/stdenv.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/cudatoolkit/stdenv.nix b/pkgs/development/compilers/cudatoolkit/stdenv.nix
index 95e783a682bf..0fee67fa9ea4 100644
--- a/pkgs/development/compilers/cudatoolkit/stdenv.nix
+++ b/pkgs/development/compilers/cudatoolkit/stdenv.nix
@@ -26,8 +26,10 @@ let
   };
   assertCondition = true;
 in
-lib.extendDerivation
-  assertCondition
-  passthruExtra
+lib.applyToOverridable
+  (lib.extendDerivation
+    assertCondition
+    passthruExtra
+  )
   cudaStdenv
 
