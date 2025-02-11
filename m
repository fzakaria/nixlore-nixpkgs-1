From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/49] haskellPackages.exact-pi: fix build
Date: Tue, 11 Feb 2025 20:13:49 +0000
Message-ID: <381264.patch.53af4a4b4e82@nixpkgs.nixlore.dev>
In-Reply-To: <381264@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264/commits/53af4a4b4e82d61d88a690b41aab02abd4c3014e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index af533f8aa0f7..4b75ba4882d3 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2048,6 +2048,9 @@ self: super: {
     revision = null;
   } super.llvm-hs-pure);
 
+  # 2025-02-11: Too strict bounds on tasty-quickcheck < 0.11
+  exact-pi = doJailbreak super.exact-pi;
+
   # Too strict bounds on dimensional
   # https://github.com/enomsg/science-constants-dimensional/pull/1
   science-constants-dimensional = doJailbreak super.science-constants-dimensional;
