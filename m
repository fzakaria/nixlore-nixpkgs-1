From: "Andreas Zweili" <andreas@zweili.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dmarc-report-converter: replace custom test with testers.testVersion
Date: Sun, 27 Oct 2024 13:58:55 +0000
Message-ID: <351666.patch.4449484156e8@nixpkgs.nixlore.dev>
In-Reply-To: <351666@nixpkgs.nixlore.dev>
References: <351666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351666/commits/4449484156e85fbfee84566dde5a780a0d3e34d2
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmarc-report-converter/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/dm/dmarc-report-converter/package.nix b/pkgs/by-name/dm/dmarc-report-converter/package.nix
index 59a7ca8aab01..8f5b3eb44270 100644
--- a/pkgs/by-name/dm/dmarc-report-converter/package.nix
+++ b/pkgs/by-name/dm/dmarc-report-converter/package.nix
@@ -3,7 +3,7 @@
   buildGoModule,
   dmarc-report-converter,
   fetchFromGitHub,
-  runCommand,
+  testers,
 }:
 
 buildGoModule rec {
@@ -25,11 +25,7 @@ buildGoModule rec {
     "-X main.version=${version}"
   ];
 
-  passthru.tests = {
-    simple = runCommand "dmarc-report-converter-test" { } ''
-      ${dmarc-report-converter}/bin/dmarc-report-converter -h > $out
-    '';
-  };
+  passthru.tests.version = testers.testVersion { package = dmarc-report-converter; };
 
   meta = {
     description = "Convert DMARC report files from xml to human-readable formats";
