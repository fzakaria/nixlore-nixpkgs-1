From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nh: add passthru.updateScript
Date: Wed, 10 Jan 2024 20:09:21 +0000
Message-ID: <280108.patch.4b7014aa8811@nixpkgs.nixlore.dev>
In-Reply-To: <280108@nixpkgs.nixlore.dev>
References: <280108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280108/commits/4b7014aa8811e53d8ba1082167125f14b31b7515
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nh/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index c32b16876dd8..0feea409df9d 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -3,6 +3,7 @@
 , installShellFiles
 , makeWrapper
 , fetchFromGitHub
+, nix-update-script
 , nvd
 , use-nom ? true
 , nix-output-monitor ? null
@@ -49,6 +50,8 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-Ul4DM8WmKvKG32zBXzpdzHZknpTQAVvrxFcEd/C1buA=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Yet another nix cli helper";
     homepage = "https://github.com/ViperML/nh";
