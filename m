From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] intel-vaapi-driver: Add passthru.updateScript
Date: Sun, 27 Oct 2024 13:33:10 +0000
Message-ID: <351663.patch.00269b87c3c1@nixpkgs.nixlore.dev>
In-Reply-To: <351663@nixpkgs.nixlore.dev>
References: <351663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351663/commits/00269b87c3c1722e1baa6275a3488a778b9dd82b
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-vaapi-driver/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/in/intel-vaapi-driver/package.nix b/pkgs/by-name/in/intel-vaapi-driver/package.nix
index 21a7f06f5f45..bc008a3de1ca 100644
--- a/pkgs/by-name/in/intel-vaapi-driver/package.nix
+++ b/pkgs/by-name/in/intel-vaapi-driver/package.nix
@@ -17,6 +17,7 @@
   enableHybridCodec ? false,
   vaapi-intel-hybrid,
   enableGui ? true,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation {
@@ -66,6 +67,8 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = with lib; {
     homepage = "https://01.org/linuxmedia";
     license = licenses.mit;
