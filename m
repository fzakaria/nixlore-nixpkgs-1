From: "Davis Schirmer" <git@djds.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] coredns: remove with lib, rec
Date: Thu, 12 Jun 2025 00:52:25 +0000
Message-ID: <416006.patch.a2e0d904770d@nixpkgs.nixlore.dev>
In-Reply-To: <416006@nixpkgs.nixlore.dev>
References: <416006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416006/commits/a2e0d904770db50a1626cba7b4f8445d31aca3dd
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coredns/package.nix | 35 +++++++++++++++++------------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index 17a15b895a29..a0bb2d9a7ef3 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -12,14 +12,14 @@
 let
   attrsToSources = attrs: builtins.map ({ repo, version, ... }: "${repo}@${version}") attrs;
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
 
@@ -125,15 +125,22 @@ buildGoModule rec {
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
