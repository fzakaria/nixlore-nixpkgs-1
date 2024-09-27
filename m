From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: remove bundled python
Date: Fri, 27 Sep 2024 22:04:57 +0000
Message-ID: <344957.patch.6474ec11bc43@nixpkgs.nixlore.dev>
In-Reply-To: <344957@nixpkgs.nixlore.dev>
References: <344957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344957/commits/6474ec11bc438f7966cd112af847c03b6756e686
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the bundled python location has changed. This reduces
~500M size.
---
 pkgs/tools/admin/google-cloud-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
index 80087bf65a5e..2064022d80c5 100644
--- a/pkgs/tools/admin/google-cloud-sdk/default.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/default.nix
@@ -49,8 +49,8 @@ in stdenv.mkDerivation rec {
     runHook preInstall
 
     mkdir -p $out/google-cloud-sdk
-    if [ -d .install/platform/bundledpythonunix ]; then
-      rm -r .install/platform/bundledpythonunix
+    if [ -d platform/bundledpythonunix ]; then
+      rm -r platform/bundledpythonunix
     fi
     cp -R * .install $out/google-cloud-sdk/
 
