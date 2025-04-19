From: "Davis Schirmer" <git@djds.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] coredns: remove meta lib inheritance
Date: Sat, 19 Apr 2025 16:04:51 +0000
Message-ID: <400104.patch.344a70543861@nixpkgs.nixlore.dev>
In-Reply-To: <400104@nixpkgs.nixlore.dev>
References: <400104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400104/commits/344a705438612721f37a3313b8235ed859731ed7
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coredns/package.nix | 29 +++++++++++------------------
 1 file changed, 11 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index 4a1ebd4c5343..0116209d58b1 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -104,22 +104,15 @@ buildGoModule (finalAttrs: {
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
