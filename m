From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.inline-python: fix libraryPkgconfigDepends
Date: Wed, 30 Apr 2025 10:36:55 +0000
Message-ID: <403018.patch.3cd9180962dc@nixpkgs.nixlore.dev>
In-Reply-To: <403018@nixpkgs.nixlore.dev>
References: <403018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403018/commits/3cd9180962dc98e669f0e826ae311871a285f932
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index ab3a42259dc0..79c0b47baf7c 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1770,4 +1770,11 @@ builtins.intersectAttrs super {
 
   # Upper bounds of text and bytestring too strict: https://github.com/zsedem/haskell-cpython/pull/24
   cpython = doJailbreak super.cpython;
+
+
+  # inline-python specifies python3-embed in its pkgconfig-depends.
+  # This is a valid pkg-config configuration, but it's not a nix package attribute.
+  inline-python = overrideCabal (drv: {
+    libraryHaskellDepends = [ pkgs.python3 ];
+  }) super.inline-python;
 }
