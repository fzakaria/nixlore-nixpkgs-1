From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_9/9]_kminion:_2.2.8_=E2=86=92_2.2.13?=
Date: Mon, 10 Jun 2024 13:15:51 +0000
Message-ID: <318792.patch.f482bcebdf8b@nixpkgs.nixlore.dev>
In-Reply-To: <318792@nixpkgs.nixlore.dev>
References: <318792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318792/commits/f482bcebdf8bc00d93b7f7a0fd7c2c6c165069f5
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kminion/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/km/kminion/package.nix b/pkgs/by-name/km/kminion/package.nix
index 053db4f4bfa3..9d9f8b150624 100644
--- a/pkgs/by-name/km/kminion/package.nix
+++ b/pkgs/by-name/km/kminion/package.nix
@@ -1,30 +1,29 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   buildGoModule,
   nixosTests,
 }:
 
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "kafka-minion";
-  version = "2.2.8";
+  version = "2.2.13";
 
   src = fetchFromGitHub {
     owner = "redpanda-data";
     repo = "kminion";
-    rev = "v${version}";
-    hash = "sha256-y9FcvWJ9izS5vkgDsiHa8TKdS4jOYLMOHJUyCPsmTZ4=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-s7kHMMU/srqww/N5szTvX6hOFDV9k9hm+0EZUxIj9So=";
   };
 
-  vendorHash = "sha256-ekOS16B2AIB4LQXOLbiaOMUvtqy8f51UJfu0uhn4gzg=";
+  vendorHash = "sha256-vdbSKEWlFH4UkuBxu0LFs8+Rwa4aWTjE8gD4zKuvcs4=";
 
   doCheck = false;
 
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=${version}"
+    "-X main.version=${finalAttrs.version}"
     "-X main.builtAt=unknown"
   ];
 
@@ -41,4 +40,4 @@ buildGoModule {
     maintainers = with maintainers; [ cafkafk ];
     mainProgram = "kminion";
   };
-}
+})
