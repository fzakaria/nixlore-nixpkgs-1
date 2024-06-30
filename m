From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bant: init at 0.1.5
Date: Sun, 30 Jun 2024 16:19:14 +0000
Message-ID: <322492.c2198611575@nixpkgs.nixlore.dev>
In-Reply-To: <322492@nixpkgs.nixlore.dev>
References: <322492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322492#issuecomment-2198611575
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggesting

```patch
--- a/pkgs/by-name/ba/bant/package.nix
+++ b/pkgs/by-name/ba/bant/package.nix
@@ -9,6 +9,7 @@
 }:
 
 let
+  system = stdenv.hostPlatform.system;
   registry = stdenv.mkDerivation {
     name = "bazel-central-registry";
     dontBuild = true;
@@ -40,7 +41,10 @@ in buildBazelPackage rec {
   '';
 
   fetchAttrs = {
-    sha256 = "sha256-ACJqybpHoMSg2ApGWkIyhdAQjIhb8gxUdo8SuWJvTNE=";
+    sha256 = {
+      aarch64-linux = "sha256-jtItWNfl+ebQqU8VWmvLsgNYNARGxN8+CTBz2nZcBEY=";
+      x86_64-linux = "sha256-ACJqybpHoMSg2ApGWkIyhdAQjIhb8gxUdo8SuWJvTNE=";
+    }.${system} or (throw "No hash for system: ${system}");
   };
 
   nativeBuildInputs = [
@@ -63,7 +67,7 @@ in buildBazelPackage rec {
     description = "Bazel/Build Analysis and Navigation Tool";
     homepage = "http://bant.build/";
     license = licenses.asl20;
-    maintainers = with maintainers; [ hzeller ];
-    platforms = platforms.all;
+    maintainers = with maintainers; [ hzeller lromor ];
+    platforms = platforms.linux;
   };
 }
```
