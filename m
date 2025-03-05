From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/44] rPackages.float: disable parallel building
Date: Wed, 05 Mar 2025 21:37:25 +0000
Message-ID: <387412.patch.5dc70716200a@nixpkgs.nixlore.dev>
In-Reply-To: <387412@nixpkgs.nixlore.dev>
References: <387412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387412/commits/5dc70716200a50e58fdaf5f9ed7bc7137cf2d3d7
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 9fd66de5efc3..615ddf5e866c 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1588,6 +1588,9 @@ let
       buildInputs = [ cacert ] ++ attrs.buildInputs;
     });
 
+    float = old.float.overrideAttrs (attrs: {
+      enableParallelBuilding = false;
+    });
 
     immunotation = let
       MHC41alleleList = fetchurl {
