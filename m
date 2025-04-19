From: "Davis Schirmer" <git@djds.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] coredns: remove with lib, rec
Date: Sat, 19 Apr 2025 16:04:50 +0000
Message-ID: <400104.patch.a2b80fcf2fcc@nixpkgs.nixlore.dev>
In-Reply-To: <400104@nixpkgs.nixlore.dev>
References: <400104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400104/commits/a2b80fcf2fccc6f157315add0e093775f8bce9df
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coredns/package.nix | 35 +++++++++++++++++------------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index c6b8320ed4a9..4a1ebd4c5343 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -31,14 +31,14 @@ let
       "${repo}@${version}"
     ) attrs;
 in
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "coredns";
   version = "1.12.1";
 
   src = fetchFromGitHub {
     owner = "coredns";
     repo = "coredns";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     sha256 = "sha256-ALGQWUUvSGXbsOoLW5e62lPv3JU5WvJMeZYkEWiRhu4=";
   };
 
@@ -104,15 +104,22 @@ buildGoModule rec {
     kubernetes-multi-node = nixosTests.kubernetes.dns-multi-node;
   };
 
-  meta = with lib; {
-    homepage = "https://coredns.io";
-    description = "DNS server that runs middleware";
-    mainProgram = "coredns";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      rushmorem
-      rtreffer
-      deltaevo
-    ];
-  };
-}
+  meta =
+    let
+      inherit (lib)
+        licenses
+        maintainers
+        ;
+    in
+    {
+      homepage = "https://coredns.io";
+      description = "DNS server that runs middleware";
+      mainProgram = "coredns";
+      license = licenses.asl20;
+      maintainers = with maintainers; [
+        rushmorem
+        rtreffer
+        deltaevo
+      ];
+    };
+})
