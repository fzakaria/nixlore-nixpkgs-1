From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-task: 3.41.0 -> 3.42.1
Date: Fri, 11 Apr 2025 12:08:51 +0000
Message-ID: <397917.patch.0c4191ee7011@nixpkgs.nixlore.dev>
In-Reply-To: <397917@nixpkgs.nixlore.dev>
References: <397917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397917/commits/0c4191ee70117f17115568748bcd69a54f5a08f7
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/go-task/task/compare/v3.41.0...v3.42.1

Changelog: https://github.com/go-task/task/blob/v3.42.1/CHANGELOG.md

This release does not fill version number even if using ldflags,
so added a temporal patch as same as homebrew.
https://github.com/Homebrew/homebrew-core/blob/bcc078ce47bbaa3abca3ff96c9905053dea07e7d/Formula/g/go-task.rb#L22-L26
---
 pkgs/by-name/go/go-task/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-task/package.nix b/pkgs/by-name/go/go-task/package.nix
index dc81f175b3dd..d89702083f62 100644
--- a/pkgs/by-name/go/go-task/package.nix
+++ b/pkgs/by-name/go/go-task/package.nix
@@ -6,20 +6,21 @@
   installShellFiles,
   nix-update-script,
   versionCheckHook,
+  fetchpatch2,
 }:
 
 buildGoModule rec {
   pname = "go-task";
-  version = "3.41.0";
+  version = "3.42.1";
 
   src = fetchFromGitHub {
     owner = "go-task";
     repo = "task";
     tag = "v${version}";
-    hash = "sha256-yJ9XTCS0BK+pcQvcbGR2ixwPODJKdfQnHgB1QoTFhzA=";
+    hash = "sha256-oA/vW4TWLePOW26xOguiAOcVxx6J2PiJFelOM0mDYBA=";
   };
 
-  vendorHash = "sha256-DR9G+I6PYk8jrR0CZiPqtuULTMekATNSLjyHACOmlbk=";
+  vendorHash = "sha256-BmpyPWCgVpx5KWET/VUYkxKE7Rni9Rnsqk5skxlxrqA=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -31,6 +32,17 @@ buildGoModule rec {
     "-X=github.com/go-task/task/v3/internal/version.version=${version}"
   ];
 
+  patches = [
+    # Workaround to avoid empty version number. Consider removing after release 3.42.2 or later.
+    # This patch was suggested in https://github.com/go-task/task/pull/2105 and is still used in the Homebrew formula.
+    # Although that PR was closed by merging https://github.com/go-task/task/pull/2131 upstream,
+    # the commit depends on other unreleased changes.
+    (fetchpatch2 {
+      url = "https://github.com/go-task/task/commit/44cb98cb0620ea98c43d0f11ce92f5692ad57212.patch?full_index=1";
+      hash = "sha256-LCaDarCeKs7fZ70DjlKdGAjRZpE5mASbhAxCbhtc5nI=";
+    })
+  ];
+
   env.CGO_ENABLED = 0;
 
   postInstall =
