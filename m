From: "Davis Schirmer" <git@djds.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] coredns: remove meta lib inheritance
Date: Thu, 12 Jun 2025 00:52:26 +0000
Message-ID: <416006.patch.247056895848@nixpkgs.nixlore.dev>
In-Reply-To: <416006@nixpkgs.nixlore.dev>
References: <416006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416006/commits/2470568958489aa5f3a7a2de2ed4307644c28861
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coredns/package.nix | 29 +++++++++++------------------
 1 file changed, 11 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index a0bb2d9a7ef3..240226ac4928 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -125,22 +125,15 @@ buildGoModule (finalAttrs: {
     kubernetes-multi-node = nixosTests.kubernetes.dns-multi-node;
   };
 
-  meta =
-    let
-      inherit (lib)
-        licenses
-        maintainers
-        ;
-    in
-    {
-      homepage = "https://coredns.io";
-      description = "DNS server that runs middleware";
-      mainProgram = "coredns";
-      license = licenses.asl20;
-      maintainers = with maintainers; [
-        rushmorem
-        rtreffer
-        deltaevo
-      ];
-    };
+  meta = {
+    homepage = "https://coredns.io";
+    description = "DNS server that runs middleware";
+    mainProgram = "coredns";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      rushmorem
+      rtreffer
+      deltaevo
+    ];
+  };
 })
