From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] build-support/go: remove unused parameters
Date: Sat, 15 Mar 2025 20:57:46 +0000
Message-ID: <390220.patch.362e56fc5670@nixpkgs.nixlore.dev>
In-Reply-To: <390220@nixpkgs.nixlore.dev>
References: <390220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390220/commits/362e56fc5670dab6bc8eb45b13c6c6955f1ae0e5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/module.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 6130eddfd558..acd6ce05a47f 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -10,11 +10,7 @@ lib.extendMkDerivation {
   ];
   extendDrvArgs =
     finalAttrs:
-{ name ? "${args.pname}-${args.version}"
-  # The source used to build the derivation.
-, src
-  # Native build inputs used for the derivation.
-, nativeBuildInputs ? [ ]
+{ nativeBuildInputs ? [ ] # Native build inputs used for the derivation.
 , passthru ? { }
 , patches ? [ ]
 
