From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aliyun-cli: refactor
Date: Sat, 15 Feb 2025 18:19:58 +0000
Message-ID: <382384.patch.0abfcbfa3246@nixpkgs.nixlore.dev>
In-Reply-To: <382384@nixpkgs.nixlore.dev>
References: <382384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382384/commits/0abfcbfa324677288ac52d543d3feb19b9a0adba
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/aliyun-cli/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/al/aliyun-cli/package.nix b/pkgs/by-name/al/aliyun-cli/package.nix
index 3953e3634efc..d4bcafbe1f10 100644
--- a/pkgs/by-name/al/aliyun-cli/package.nix
+++ b/pkgs/by-name/al/aliyun-cli/package.nix
@@ -2,6 +2,8 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -9,11 +11,11 @@ buildGoModule rec {
   version = "3.0.211";
 
   src = fetchFromGitHub {
-    rev = "v${version}";
     owner = "aliyun";
-    repo = pname;
-    fetchSubmodules = true;
+    repo = "aliyun-cli";
+    tag = "v${version}";
     hash = "sha256-6msh6bGL++nXVzwwNW6fFZbkN40ieL+SpgRownIs9aE=";
+    fetchSubmodules = true;
   };
 
   vendorHash = "sha256-wHdSDBxDArVbD5+EgGcIpQ+NLg5BKXo2v3WM4ni1efc=";
@@ -26,16 +28,20 @@ buildGoModule rec {
     "-X github.com/aliyun/aliyun-cli/cli.Version=${version}"
   ];
 
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
   postInstall = ''
-    mv $out/bin/main $out/bin/aliyun
+    install -Dm755 $out/bin/main $out/bin/aliyun
   '';
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Tool to manage and use Alibaba Cloud resources through a command line interface";
     homepage = "https://github.com/aliyun/aliyun-cli";
     changelog = "https://github.com/aliyun/aliyun-cli/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ ornxka ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ornxka ];
     mainProgram = "aliyun";
   };
 }
