From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] threema-desktop: fix build
Date: Mon, 19 Aug 2024 18:57:59 +0000
Message-ID: <335883.patch.8d974586d7dc@nixpkgs.nixlore.dev>
In-Reply-To: <335883@nixpkgs.nixlore.dev>
References: <335883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335883/commits/8d974586d7dcf01643dc999c6a9c56c83a3a0dd6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/threema-desktop/default.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/threema-desktop/default.nix b/pkgs/applications/networking/instant-messengers/threema-desktop/default.nix
index 2f71df5cef5a..25878085a30f 100644
--- a/pkgs/applications/networking/instant-messengers/threema-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/threema-desktop/default.nix
@@ -32,7 +32,7 @@ let
     npmBuildScript = "dist";
 
     nativeBuildInputs = [
-      python3 # Used by gyp
+      (python3.withPackages (ps: [ ps.setuptools ])) # Used by gyp
     ];
 
     patches = [
