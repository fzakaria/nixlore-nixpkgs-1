From: "someplaceguy" <someplaceguy@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal: fix build when doCheck = false
Date: Thu, 21 Dec 2023 17:33:30 +0000
Message-ID: <275867.patch.7834eaf50c2d@nixpkgs.nixlore.dev>
In-Reply-To: <275867@nixpkgs.nixlore.dev>
References: <275867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275867/commits/7834eaf50c2d964d9baee821b8dcc58b90510588
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #275863
---
 pkgs/development/libraries/xdg-desktop-portal/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
index 905675c40659..fa05467d83e6 100644
--- a/pkgs/development/libraries/xdg-desktop-portal/default.nix
+++ b/pkgs/development/libraries/xdg-desktop-portal/default.nix
@@ -110,6 +110,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dinstalled_test_prefix=${placeholder "installedTests"}"
   ] ++ lib.optionals (!enableGeoLocation) [
     "-Dgeoclue=disabled"
+  ] ++ lib.optionals (!finalAttrs.doCheck) [
+    "-Dpytest=disabled"
   ];
 
   doCheck = true;
