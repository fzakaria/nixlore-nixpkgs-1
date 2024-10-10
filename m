From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] homebox: add passthru.tests
Date: Thu, 10 Oct 2024 15:17:38 +0000
Message-ID: <347753.patch.fbf6e9688545@nixpkgs.nixlore.dev>
In-Reply-To: <347753@nixpkgs.nixlore.dev>
References: <347753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347753/commits/fbf6e96885453313b96ecd9e331e0afad3ce89c9
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homebox/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
index 2745805fbc6e..2f546a7a4238 100644
--- a/pkgs/by-name/ho/homebox/package.nix
+++ b/pkgs/by-name/ho/homebox/package.nix
@@ -7,6 +7,7 @@
   go,
   git,
   cacert,
+  nixosTests,
 }:
 let
   pname = "homebox";
@@ -72,6 +73,12 @@ buildGoModule {
     "-X main.commit=${version}"
   ];
 
+  passthru = {
+    tests = {
+      inherit (nixosTests) homebox;
+    };
+  };
+
   meta = {
     mainProgram = "api";
     homepage = "https://homebox.software/";
