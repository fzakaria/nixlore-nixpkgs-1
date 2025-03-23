From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] izrss: migrate to finalAttrs
Date: Sun, 23 Mar 2025 21:22:59 +0000
Message-ID: <392515.patch.883f9fc6f635@nixpkgs.nixlore.dev>
In-Reply-To: <392515@nixpkgs.nixlore.dev>
References: <392515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392515/commits/883f9fc6f635c425d909dc6b70b15ad55508b5f4
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iz/izrss/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/iz/izrss/package.nix b/pkgs/by-name/iz/izrss/package.nix
index a9f6c15fef12..2c96cd67cc06 100644
--- a/pkgs/by-name/iz/izrss/package.nix
+++ b/pkgs/by-name/iz/izrss/package.nix
@@ -4,31 +4,28 @@
   fetchFromGitHub,
   ...
 }:
-let
-  version = "0.2.0";
-in
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "izrss";
-  inherit version;
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "isabelroses";
     repo = "izrss";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-t+RtdKrYI0MNGSR1ABvClKv+hUJ4Tpg7yKS2qbm7BKc=";
   };
 
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=${version}"
+    "-X main.version=${finalAttrs.version}"
   ];
 
   vendorHash = "sha256-2L/EUoPbz6AZqv84XPhiZhImOL4wyBOzx6Od4+nTJeY=";
 
   meta = {
     description = "RSS feed reader for the terminal written in Go";
-    changelog = "https://github.com/isabelroses/izrss/releases/v${version}";
+    changelog = "https://github.com/isabelroses/izrss/releases/v${finalAttrs.version}";
     homepage = "https://github.com/isabelroses/izrss";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
@@ -37,4 +34,4 @@ buildGoModule {
     ];
     mainProgram = "izrss";
   };
-}
+})
