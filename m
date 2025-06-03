From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notation: use finalAttrs
Date: Tue, 03 Jun 2025 08:25:36 +0000
Message-ID: <413519.patch.81018611de2e@nixpkgs.nixlore.dev>
In-Reply-To: <413519@nixpkgs.nixlore.dev>
References: <413519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413519/commits/81018611de2e47a87467206a18adc5daab0790f0
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notation/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/no/notation/package.nix b/pkgs/by-name/no/notation/package.nix
index 1d3ee6f1eb1f..93127ccb8def 100644
--- a/pkgs/by-name/no/notation/package.nix
+++ b/pkgs/by-name/no/notation/package.nix
@@ -4,17 +4,16 @@
   fetchFromGitHub,
   installShellFiles,
   testers,
-  notation,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "notation";
   version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "notaryproject";
     repo = "notation";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-l9A5AwKJ/atN92Oral6PRH2nCbMJ+/ST9weXYRZXWms=";
   };
 
@@ -30,7 +29,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/notaryproject/notation/internal/version.Version=${version}"
+    "-X github.com/notaryproject/notation/internal/version.Version=${finalAttrs.version}"
     "-X github.com/notaryproject/notation/internal/version.BuildMetadata="
   ];
 
@@ -42,7 +41,7 @@ buildGoModule rec {
   '';
 
   passthru.tests.version = testers.testVersion {
-    package = notation;
+    package = finalAttrs.finalPackage;
     command = "notation version";
   };
 
@@ -53,4 +52,4 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [ aaronjheng ];
     mainProgram = "notation";
   };
-}
+})
