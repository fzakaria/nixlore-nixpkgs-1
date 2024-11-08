From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qt6: expose `darwinVersionInputs`
Date: Fri, 08 Nov 2024 21:24:35 +0000
Message-ID: <354599.patch.51190abf6296@nixpkgs.nixlore.dev>
In-Reply-To: <354599@nixpkgs.nixlore.dev>
References: <354599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354599/commits/51190abf6296e61da41a11204212c5c893e52462
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a little gross as it’s not a very good name and should
really be considered an internal API, but PySide wants it.
---
 pkgs/development/libraries/qt-6/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index a4aa9124c3b9..0fcae043a793 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -50,7 +50,7 @@ let
     in
     {
 
-      inherit callPackage srcs;
+      inherit callPackage srcs darwinVersionInputs;
 
       qtModule = callPackage ./qtModule.nix {
         inherit darwinVersionInputs;
