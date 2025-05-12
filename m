From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-task: 3.43.2 -> 3.43.3
Date: Mon, 12 May 2025 10:40:29 +0000
Message-ID: <406418.patch.1a1e9437e1c6@nixpkgs.nixlore.dev>
In-Reply-To: <406418@nixpkgs.nixlore.dev>
References: <406418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406418/commits/1a1e9437e1c693f15c07293c09d7f7c8d2253c0d
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-task/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/go/go-task/package.nix b/pkgs/by-name/go/go-task/package.nix
index 48d9eaf0ebff..e0efeadb41c6 100644
--- a/pkgs/by-name/go/go-task/package.nix
+++ b/pkgs/by-name/go/go-task/package.nix
@@ -8,15 +8,15 @@
   versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "go-task";
-  version = "3.43.2";
+  version = "3.43.3";
 
   src = fetchFromGitHub {
     owner = "go-task";
     repo = "task";
-    tag = "v${version}";
-    hash = "sha256-duq5OGUFki0OK/U09EmzBtTH5ObXdWwNYrmenUyubr0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZIZdk0yyykjjSdH6YG8K8WpI8e8426odk8RxISsJe80=";
   };
 
   vendorHash = "sha256-3Uu0ozwOgp6vQh+s9nGKojw6xPUI49MjjPqKh9g35lQ=";
@@ -28,7 +28,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X=github.com/go-task/task/v3/internal/version.version=${version}"
+    "-X=github.com/go-task/task/v3/internal/version.version=${finalAttrs.version}"
   ];
 
   env.CGO_ENABLED = 0;
@@ -56,8 +56,8 @@ buildGoModule rec {
   meta = with lib; {
     homepage = "https://taskfile.dev/";
     description = "Task runner / simpler Make alternative written in Go";
-    changelog = "https://github.com/go-task/task/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/go-task/task/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ parasrah ];
   };
-}
+})
