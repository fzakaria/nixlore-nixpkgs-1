From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.vapoursynth: remove useless $src from unittestFlagsArray
Date: Sat, 09 Nov 2024 17:17:35 +0000
Message-ID: <354811.patch.5ea3790cbe82@nixpkgs.nixlore.dev>
In-Reply-To: <354811@nixpkgs.nixlore.dev>
References: <354811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354811/commits/5ea3790cbe8254f2a432d48a0ff1dcda1e466560
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids the use of bash eval in unittestFlagsArray, which we want to
remove.
---
 pkgs/development/python-modules/vapoursynth/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/vapoursynth/default.nix b/pkgs/development/python-modules/vapoursynth/default.nix
index 1fb1d4be03ef..8e50bba69a4d 100644
--- a/pkgs/development/python-modules/vapoursynth/default.nix
+++ b/pkgs/development/python-modules/vapoursynth/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage {
 
   unittestFlagsArray = [
     "-s"
-    "$src/test"
+    "test"
     "-p"
     "'*test.py'"
   ];
