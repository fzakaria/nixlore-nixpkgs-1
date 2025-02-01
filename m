From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aliyun-cli: 3.0.211 -> 3.0.252
Date: Sat, 01 Feb 2025 00:38:01 +0000
Message-ID: <378385.patch.fc1f0026fc1d@nixpkgs.nixlore.dev>
In-Reply-To: <378385@nixpkgs.nixlore.dev>
References: <378385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378385/commits/fc1f0026fc1dfc626e9e8d54057ab4b882e3737c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/aliyun-cli/package.nix | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/al/aliyun-cli/package.nix b/pkgs/by-name/al/aliyun-cli/package.nix
index 3953e3634efc..28dd1e64d091 100644
--- a/pkgs/by-name/al/aliyun-cli/package.nix
+++ b/pkgs/by-name/al/aliyun-cli/package.nix
@@ -2,21 +2,23 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
 }:
 
 buildGoModule rec {
   pname = "aliyun-cli";
-  version = "3.0.211";
+  version = "3.0.252";
 
   src = fetchFromGitHub {
-    rev = "v${version}";
     owner = "aliyun";
-    repo = pname;
+    repo = "aliyun-cli";
+    tag = "v${version}";
+    hash = "sha256-BNoNO8HQQGkUTR2MfpolF+PRo7YgT0hUbi5n+zPst6c=";
     fetchSubmodules = true;
-    hash = "sha256-6msh6bGL++nXVzwwNW6fFZbkN40ieL+SpgRownIs9aE=";
   };
 
-  vendorHash = "sha256-wHdSDBxDArVbD5+EgGcIpQ+NLg5BKXo2v3WM4ni1efc=";
+  vendorHash = "sha256-xwhq1UJ73Xxmt3NkpQMCrcl9N0F833N3/V+O+w1SVrQ=";
 
   subPackages = [ "main" ];
 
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
