From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] httping: fix version test
Date: Sat, 01 Mar 2025 08:46:48 +0000
Message-ID: <386012.patch.00586bd85978@nixpkgs.nixlore.dev>
In-Reply-To: <386012@nixpkgs.nixlore.dev>
References: <386012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386012/commits/00586bd8597847e409ea1ce585681832b64a7d8e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httping/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ht/httping/package.nix b/pkgs/by-name/ht/httping/package.nix
index 41c9e3dd3e71..b1624175d465 100644
--- a/pkgs/by-name/ht/httping/package.nix
+++ b/pkgs/by-name/ht/httping/package.nix
@@ -45,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     tests.version = testers.testVersion {
       command = "${lib.getExe finalAttrs.finalPackage} --version";
       package = finalAttrs.finalPackage;
+      version = "v${finalAttrs.version}";
     };
     updateScript = nix-update-script { };
   };
