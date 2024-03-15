From: "Devan Carpenter" <git@dvn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] update script; description; maintainer
Date: Fri, 15 Mar 2024 15:48:37 +0000
Message-ID: <296181.patch.ad8e65b362f0@nixpkgs.nixlore.dev>
In-Reply-To: <296181@nixpkgs.nixlore.dev>
References: <296181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296181/commits/ad8e65b362f0daa10007ee8672c5c02d230d7c35
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keila/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keila/package.nix b/pkgs/by-name/ke/keila/package.nix
index 75690590bd32..aca2e71289d2 100644
--- a/pkgs/by-name/ke/keila/package.nix
+++ b/pkgs/by-name/ke/keila/package.nix
@@ -1,6 +1,5 @@
 { lib, beamPackages
 , fetchFromGitHub
-, ...
 }:
 
 beamPackages.mixRelease rec {
@@ -18,10 +17,13 @@ beamPackages.mixRelease rec {
     inherit beamPackages lib;
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
-    description = "Keila is an Open Source alternative to newsletter tools like Mailchimp or Sendinblue.";
+    description = "Open Source alternative to newsletter tools like Mailchimp or Sendinblue";
     homepage = "https://keila.io";
     license = licenses.agpl3;
     platforms = platforms.unix;
+    maintainers = with lib.maintainers; [ dvn0 ];
   };
 }
