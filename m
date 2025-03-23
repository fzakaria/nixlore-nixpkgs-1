From: "Kai" <k.clasen@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich-go: 0.22.1 -> 0.25.0
Date: Sun, 23 Mar 2025 06:49:27 +0000
Message-ID: <392288.patch.00a3a62a70f6@nixpkgs.nixlore.dev>
In-Reply-To: <392288@nixpkgs.nixlore.dev>
References: <392288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392288/commits/00a3a62a70f6c2ca919befeda4b8a7319ce8be2b
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/simulot/immich-go/compare/0.22.1...v0.25.0

Changelog: https://github.com/simulot/immich-go/releases/tag/v0.25.0
---
 pkgs/by-name/im/immich-go/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/im/immich-go/package.nix b/pkgs/by-name/im/immich-go/package.nix
index 22337bcf166b..c5489541fc69 100644
--- a/pkgs/by-name/im/immich-go/package.nix
+++ b/pkgs/by-name/im/immich-go/package.nix
@@ -5,16 +5,17 @@
   nix-update-script,
   testers,
   immich-go,
+  writableTmpDirAsHomeHook,
 }:
 buildGoModule rec {
   pname = "immich-go";
-  version = "0.22.1";
+  version = "0.25.0";
 
   src = fetchFromGitHub {
     owner = "simulot";
     repo = "immich-go";
-    rev = "${version}";
-    hash = "sha256-6bLjHKkEghbY+UQFrgbfeHwOjtks1HjXbDXEr7DuJbU=";
+    tag = "v${version}";
+    hash = "sha256-C7QfuCJNraOan6N67k7k30hKwJUDzRCNvWpJM3N328s=";
 
     # Inspired by: https://github.com/NixOS/nixpkgs/blob/f2d7a289c5a5ece8521dd082b81ac7e4a57c2c5c/pkgs/applications/graphics/pdfcpu/default.nix#L20-L32
     # The intention here is to write the information into files in the `src`'s
@@ -31,27 +32,31 @@ buildGoModule rec {
     '';
   };
 
-  vendorHash = "sha256-jED1K2zHv60zxMY4P7Z739uzf7PtlsnvZyStOSLKi4M=";
+  vendorHash = "sha256-J8vqii0X6GGmOCJ6L9lILz9NQEPa7Idg/ULrdRqBS9U=";
 
   # options used by upstream:
-  # https://github.com/simulot/immich-go/blob/0.13.2/.goreleaser.yaml
+  # https://github.com/simulot/immich-go/blob/v0.25.0/.goreleaser.yaml
   ldflags = [
     "-s"
     "-w"
     "-extldflags=-static"
-    "-X main.version=${version}"
+    "-X github.com/simulot/immich-go/app.Version=${version}"
   ];
 
   preBuild = ''
-    ldflags+=" -X main.commit=$(cat COMMIT)"
-    ldflags+=" -X main.date=$(cat SOURCE_DATE)"
+    ldflags+=" -X github.com/simulot/immich-go/Commit=$(cat COMMIT)"
+    ldflags+=" -X github.com/simulot/immich-go/Date=$(cat SOURCE_DATE)"
   '';
 
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
   passthru = {
     updateScript = nix-update-script { };
     tests.versionTest = testers.testVersion {
       package = immich-go;
-      command = "immich-go -version";
+      command = "immich-go --version";
       version = version;
     };
   };
@@ -66,6 +71,6 @@ buildGoModule rec {
     mainProgram = "immich-go";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ kai-tub ];
-    changelog = "https://github.com/simulot/immich-go/releases/tag/${version}";
+    changelog = "https://github.com/simulot/immich-go/releases/tag/${src.tag}";
   };
 }
