From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] handbrake: move makeFlags
Date: Wed, 03 Jul 2024 21:29:17 +0000
Message-ID: <324418.patch.55da5f50bdeb@nixpkgs.nixlore.dev>
In-Reply-To: <324418@nixpkgs.nixlore.dev>
References: <324418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324418/commits/55da5f50bdeb050767bb3bd1621a3314a9a38fad
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handbrake/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
index 47b913179639..72ed40d090c6 100644
--- a/pkgs/by-name/ha/handbrake/package.nix
+++ b/pkgs/by-name/ha/handbrake/package.nix
@@ -192,6 +192,8 @@ let
     ++ optional stdenv.isDarwin "--disable-xcode"
     ++ optional stdenv.hostPlatform.isx86 "--harden";
 
+    makeFlags = [ "--directory=build" ];
+
     # NOTE: 2018-12-27: Check NixOS HandBrake test if changing
     NIX_LDFLAGS = [ "-lx265" ];
 
@@ -201,7 +203,6 @@ let
     dontUseNinjaBuild = true;
     dontUseNinjaInstall = true;
 
-    makeFlags = [ "--directory=build" ];
 
     postPatch = ''
       install -Dm444 ${versionFile} ${versionFile.name}
