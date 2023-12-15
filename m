From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gofumpt: add updateScript, version test, changelog
Date: Fri, 15 Dec 2023 15:46:50 +0000
Message-ID: <274492.patch.b7359dd649f4@nixpkgs.nixlore.dev>
In-Reply-To: <274492@nixpkgs.nixlore.dev>
References: <274492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274492/commits/b7359dd649f48b74ca9e68bca604d47b079b57ea
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9eaf29c2b8146882d2ffafbad35333852df25deb)
---
 pkgs/development/tools/gofumpt/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/gofumpt/default.nix b/pkgs/development/tools/gofumpt/default.nix
index 1a6e53afa025..5682796bafaf 100644
--- a/pkgs/development/tools/gofumpt/default.nix
+++ b/pkgs/development/tools/gofumpt/default.nix
@@ -1,4 +1,10 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, nix-update-script
+, testVersion
+, gofumpt
+}:
 
 buildGoModule rec {
   pname = "gofumpt";
@@ -22,9 +28,18 @@ buildGoModule rec {
     "-skip=^TestScript/diagnose$"
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testVersion {
+      package = gofumpt;
+      version = "v${version}";
+    };
+  };
+
   meta = with lib; {
     description = "A stricter gofmt";
     homepage = "https://github.com/mvdan/gofumpt";
+    changelog = "https://github.com/mvdan/gofumpt/releases/tag/v${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ rvolosatovs ];
     mainProgram = "gofumpt";
