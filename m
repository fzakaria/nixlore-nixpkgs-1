From: "Jeremy Baxter" <jeremy@baxters.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dmd: use latest gcc stdenv
Date: Sat, 06 Jul 2024 07:00:11 +0000
Message-ID: <324982.patch.818f30bbed93@nixpkgs.nixlore.dev>
In-Reply-To: <324982@nixpkgs.nixlore.dev>
References: <324982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324982/commits/818f30bbed93360e4af28434ab7d72aceca740a0
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cad427f99100..5e8c6da85460 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7256,12 +7256,9 @@ with pkgs;
 
   dleyna-server = callPackage ../development/libraries/dleyna-server { };
 
-  dmd = callPackage ../by-name/dm/dmd/package.nix ({
+  dmd = callPackage ../by-name/dm/dmd/package.nix {
     inherit (darwin.apple_sdk.frameworks) Foundation;
-  } // lib.optionalAttrs stdenv.isLinux {
-    # https://github.com/NixOS/nixpkgs/pull/206907#issuecomment-1527034123
-    stdenv = gcc11Stdenv;
-  });
+  };
 
   dmg2img = callPackage ../tools/misc/dmg2img { };
 
