From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitmux: use finalAttrs pattern
Date: Mon, 31 Mar 2025 11:59:20 +0000
Message-ID: <394895.patch.dcf592b94dfa@nixpkgs.nixlore.dev>
In-Reply-To: <394895@nixpkgs.nixlore.dev>
References: <394895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394895/commits/dcf592b94dfa92e6d228eaf8b7886d1570f689d6
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/gitmux/default.nix          | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/version-management/gitmux/default.nix b/pkgs/applications/version-management/gitmux/default.nix
index b3c1189fe3d1..148e26cae34f 100644
--- a/pkgs/applications/version-management/gitmux/default.nix
+++ b/pkgs/applications/version-management/gitmux/default.nix
@@ -3,30 +3,28 @@
   buildGoModule,
   lib,
   testers,
-  gitmux,
   git,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "gitmux";
   version = "0.11.2";
 
   src = fetchFromGitHub {
     owner = "arl";
-    repo = pname;
-    rev = "v${version}";
+    repo = "gitmux";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-0Cw98hTg8qPu7BUTBDEgFBOpoCxstPW9HeNXQUUjgGA=";
   };
 
   vendorHash = "sha256-PHY020MIuLlC1LqNGyBJRNd7J+SzoHbNMPAil7CKP/M=";
 
   nativeCheckInputs = [ git ];
-  doCheck = true;
 
-  ldflags = [ "-X main.version=${version}" ];
+  ldflags = [ "-X main.version=${finalAttrs.version}" ];
 
   passthru.tests.version = testers.testVersion {
-    package = gitmux;
+    package = finalAttrs.finalPackage;
     command = "gitmux -V";
   };
 
@@ -39,4 +37,4 @@ buildGoModule rec {
     maintainers = with maintainers; [ nialov ];
     mainProgram = "gitmux";
   };
-}
+})
