From: "fairct" <fairct@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/os-specific/linux/r8168/default.nix
Date: Mon, 13 May 2024 02:40:12 +0000
Message-ID: <311238.patch.0a58cfd63c0c@nixpkgs.nixlore.dev>
In-Reply-To: <311238@nixpkgs.nixlore.dev>
References: <311238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311238/commits/0a58cfd63c0c8dbadaa59f6664388eb422b065c0
X-GitHub-Login: fairct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/os-specific/linux/r8168/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/r8168/default.nix b/pkgs/os-specific/linux/r8168/default.nix
index ab02721445c4..b3e286629e2d 100644
--- a/pkgs/os-specific/linux/r8168/default.nix
+++ b/pkgs/os-specific/linux/r8168/default.nix
@@ -54,6 +54,6 @@ in stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [];
-    broken = (lib.versions.majorMinor kernel.modDirVersion) > "6.8";
+    broken = lib.versionAtLeast kernel.modDirVersion "6.9";
   };
 }
