From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xurls: 2.5.0-unstable-2024-11-03 -> 2.6.0
Date: Thu, 05 Jun 2025 17:35:13 +0000
Message-ID: <414291.patch.8eb2c07e2a9f@nixpkgs.nixlore.dev>
In-Reply-To: <414291@nixpkgs.nixlore.dev>
References: <414291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414291/commits/8eb2c07e2a9f1ae99e150eb73f378433b35b5115
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mvdan/xurls/compare/7c973a26c7bd6ecd8d86bb435d93ff98df2710fa...v2.6.0
---
 pkgs/by-name/xu/xurls/package.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/xu/xurls/package.nix b/pkgs/by-name/xu/xurls/package.nix
index b507226e60d6..3b9dc3f1f9c2 100644
--- a/pkgs/by-name/xu/xurls/package.nix
+++ b/pkgs/by-name/xu/xurls/package.nix
@@ -1,31 +1,32 @@
 {
-  buildGoModule,
   lib,
+  buildGoModule,
   fetchFromGitHub,
 }:
 
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "xurls";
-  version = "2.5.0-unstable-2024-11-03";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "mvdan";
     repo = "xurls";
-    rev = "7c973a26c7bd6ecd8d86bb435d93ff98df2710fa";
-    sha256 = "sha256-jZmlM9rs+N0ks7msmb3eJ96aTYp0qUo/1bgLAgHnvSo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cfiMrJuzm5wpVKSyhta4ovARbp5B6K30l3+I/KOsZM4=";
   };
 
-  vendorHash = "sha256-W6Z1E6a+qBdOuyHoiT6YA+CAJHBJ0FTYH8AntiKvVBY=";
+  vendorHash = "sha256-Bks47kusGgVsbNiLq3QxP/dhIp72HGYeMhdifFwY340=";
 
   ldflags = [
     "-s"
     "-w"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Extract urls from text";
     homepage = "https://github.com/mvdan/xurls";
-    maintainers = with maintainers; [ koral ];
-    license = licenses.bsd3;
+    mainProgram = "xurls";
+    maintainers = with lib.maintainers; [ koral ];
+    license = lib.licenses.bsd3;
   };
-}
+})
