From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] qt6.stdenv: drop overrideSDK
Date: Tue, 08 Oct 2024 02:54:18 +0000
Message-ID: <347216.patch.0725c33a50ad@nixpkgs.nixlore.dev>
In-Reply-To: <347216@nixpkgs.nixlore.dev>
References: <347216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347216/commits/0725c33a50ad2df7fe87e75a0e6dd3aeb37c3301
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt is using the new Darwin SDK, which no longer requires overrideSDK to
change the SDK version or set the deployment target.
---
 pkgs/development/libraries/qt-6/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index 00b57472488b..f7bdfc98a313 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -26,11 +26,7 @@ let
     let
       callPackage = self.newScope ({
         inherit (self) qtModule;
-        inherit srcs python3;
-        stdenv =
-          if stdenv.hostPlatform.isDarwin
-          then overrideSDK stdenv { darwinMinVersion = "11.0"; darwinSdkVersion = "12.3"; }
-          else stdenv;
+        inherit srcs python3 stdenv;
       });
     in
     {
