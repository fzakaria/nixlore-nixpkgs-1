From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/40] darwin."10.13.6".libplatform: Adopt
Date: Fri, 08 Dec 2023 22:33:53 +0000
Message-ID: <273017.patch.4d96fd758d20@nixpkgs.nixlore.dev>
In-Reply-To: <273017@nixpkgs.nixlore.dev>
References: <273017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273017/commits/4d96fd758d20f1a0c34824e2f32b30f280599417
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/libplatform/10.13.6.nix    | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/libplatform/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/libplatform/10.13.6.nix
index 35e0d9e8fc38..cf538d0b787a 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libplatform/10.13.6.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libplatform/10.13.6.nix
@@ -1,4 +1,4 @@
-{ appleDerivation', stdenvNoCC }:
+{ lib, appleDerivation', stdenvNoCC }:
 
 appleDerivation' stdenvNoCC {
   installPhase = ''
@@ -17,4 +17,8 @@ appleDerivation' stdenvNoCC {
     setjmp.h
     ucontext.h
   '';
+
+  meta = {
+    maintainers = with lib.maintainers; [ toonn ];
+  };
 }
