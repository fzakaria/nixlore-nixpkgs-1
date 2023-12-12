From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opentelemetry-collector: 0.90.1 -> 0.92.0
Date: Tue, 12 Dec 2023 08:57:27 +0000
Message-ID: <273739.patch.26748b3ec878@nixpkgs.nixlore.dev>
In-Reply-To: <273739@nixpkgs.nixlore.dev>
References: <273739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273739/commits/26748b3ec87857b8685db1df37cd9f5ed0272e74
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-telemetry/opentelemetry-collector/compare/v0.90.1...v0.92.0

Changelog: https://github.com/open-telemetry/opentelemetry-collector/blob/v0.92.0/CHANGELOG.md
---
 .../misc/opentelemetry-collector/default.nix    | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/opentelemetry-collector/default.nix b/pkgs/tools/misc/opentelemetry-collector/default.nix
index b078361bf057..4cce03255c9f 100644
--- a/pkgs/tools/misc/opentelemetry-collector/default.nix
+++ b/pkgs/tools/misc/opentelemetry-collector/default.nix
@@ -2,23 +2,24 @@
 , buildGoModule
 , fetchFromGitHub
 , installShellFiles
+, nix-update-script
 , testers
 , opentelemetry-collector
 }:
 
 buildGoModule rec {
   pname = "opentelemetry-collector";
-  version = "0.90.1";
+  version = "0.92.0";
 
   src = fetchFromGitHub {
     owner = "open-telemetry";
     repo = "opentelemetry-collector";
     rev = "v${version}";
-    hash = "sha256-JKcYvJtuN38VrhcVFHRc0CKTH+x8HShs1/Ui0iN1jNo=";
+    hash = "sha256-4hvnvRBow5H4x8zvPNEFxx8bvRzZy+aQxCqmihIZ13A=";
   };
   # there is a nested go.mod
   sourceRoot = "${src.name}/cmd/otelcorecol";
-  vendorHash = "sha256-vaWOUc4CwiCDqe1szrBcgbHXQH/OkGTN0iqh+3CKPLQ=";
+  vendorHash = "sha256-PE9KGw0Wi9kTd+CY6AC/t2PTfBufH254xOJI6T59dj8=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -41,10 +42,12 @@ buildGoModule rec {
       --zsh <($out/bin/otelcorecol completion zsh)
   '';
 
-  passthru.tests.version = testers.testVersion {
-    inherit version;
-    package = opentelemetry-collector;
-    command = "otelcorecol -v";
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = opentelemetry-collector;
+      command = "otelcorecol -v";
+    };
   };
 
   meta = with lib; {
