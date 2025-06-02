From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtail: 3.0.23 -> 3.2.4
Date: Mon, 02 Jun 2025 22:55:05 +0000
Message-ID: <413404.patch.99d0c8ba46c0@nixpkgs.nixlore.dev>
In-Reply-To: <413404@nixpkgs.nixlore.dev>
References: <413404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413404/commits/99d0c8ba46c07eede6e72af0fc90368f343aca29
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jaqx0r/mtail/compare/v3.0.23...v3.2.4
---
 pkgs/by-name/mt/mtail/package.nix | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mt/mtail/package.nix b/pkgs/by-name/mt/mtail/package.nix
index 70077d7783c9..ec192cdd1df4 100644
--- a/pkgs/by-name/mt/mtail/package.nix
+++ b/pkgs/by-name/mt/mtail/package.nix
@@ -3,20 +3,25 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
+  gotools,
 }:
 
 buildGoModule rec {
   pname = "mtail";
-  version = "3.0.23";
+  version = "3.2.4";
 
   src = fetchFromGitHub {
     owner = "jaqx0r";
     repo = "mtail";
     rev = "v${version}";
-    hash = "sha256-B/to05/qORplhNyz0s7t/WgpmOJ6UZoKnmJfqaf6Htc=";
+    hash = "sha256-3ox+EXd5/Rh3N/7GbX+JUmH4C9j/Er+REkUHZndTxw0=";
   };
 
-  vendorHash = "sha256-jE1tcZJ7TaMC3yegBHE3Zad9sF0EfbHxDA8ffehNL4U=";
+  vendorHash = "sha256-7EQFO7dlVhBwHdY6c3WmxJo4WdCUJbWKw5P4fL6jBsA=";
+
+  nativeBuildInputs = [
+    gotools # goyacc
+  ];
 
   ldflags = [
     "-X=main.Branch=main"
@@ -27,11 +32,20 @@ buildGoModule rec {
   # fails on darwin with: write unixgram -> <tmpdir>/rsyncd.log: write: message too long
   doCheck = !stdenv.hostPlatform.isDarwin;
 
-  meta = with lib; {
+  checkFlags = [
+    # can only be executed under bazel
+    "-skip=TestExecMtail"
+  ];
+
+  preBuild = ''
+    GOOS= GOARCH= go generate ./...
+  '';
+
+  meta = {
     description = "Tool for extracting metrics from application logs";
     homepage = "https://github.com/jaqx0r/mtail";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ nickcao ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nickcao ];
     mainProgram = "mtail";
   };
 }
