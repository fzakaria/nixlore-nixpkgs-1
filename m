From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pflask: pin to python311
Date: Sun, 10 Nov 2024 08:30:22 +0000
Message-ID: <354944.patch.797b0cd53a05@nixpkgs.nixlore.dev>
In-Reply-To: <354944@nixpkgs.nixlore.dev>
References: <354944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354944/commits/797b0cd53a05561bb3a401524bff9e4e13fefef7
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pflask/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pf/pflask/package.nix b/pkgs/by-name/pf/pflask/package.nix
index 1596498cd9ac..f823d49201f8 100644
--- a/pkgs/by-name/pf/pflask/package.nix
+++ b/pkgs/by-name/pf/pflask/package.nix
@@ -5,9 +5,10 @@
   fetchpatch,
   python3,
   wafHook,
+  waf,
 }:
 
-stdenv.mkDerivation ({
+stdenv.mkDerivation (finalAttrs: {
   pname = "pflask";
   version = "unstable-2018-01-23";
 
@@ -28,9 +29,20 @@ stdenv.mkDerivation ({
     })
   ];
 
+  waf-version = "2.0.27";
+
   nativeBuildInputs = [
     python3
-    wafHook
+    (wafHook.override {
+      waf = waf.overrideAttrs (old: {
+        version = finalAttrs.waf-version;
+        src = fetchFromGitHub {
+          inherit (old.src) owner repo;
+          rev = "waf-${finalAttrs.waf-version}";
+          hash = "sha256-GeEoD5CHubwR4ndGk7J7czEf0hWtPQr88TqJDPqeK0s=";
+        };
+      });
+    })
   ];
 
   postInstall = ''
