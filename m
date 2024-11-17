From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zed-editor: fix update script
Date: Sun, 17 Nov 2024 16:30:44 +0000
Message-ID: <356757.patch.38a486b842ee@nixpkgs.nixlore.dev>
In-Reply-To: <356757@nixpkgs.nixlore.dev>
References: <356757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356757/commits/38a486b842eeab0601c814f4036b69327e18c6c6
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-editor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 2a87dae3f59a..b774a044e255 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -286,7 +286,7 @@ rustPlatform.buildRustPackage rec {
   passthru = {
     updateScript = gitUpdater {
       rev-prefix = "v";
-      ignoredVersions = "pre";
+      ignoredVersions = "(*-pre|0.999999.0|0.9999-temporary)";
     };
     fhs = fhs { };
     fhsWithPackages = f: fhs { additionalPkgs = f; };
