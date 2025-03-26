From: "Patrick Jackson" <patrick@jackson.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retext: fix case-sensitive substituteInPlace call
Date: Wed, 26 Mar 2025 19:44:16 +0000
Message-ID: <393482.patch.bee615ca98fe@nixpkgs.nixlore.dev>
In-Reply-To: <393482@nixpkgs.nixlore.dev>
References: <393482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393482/commits/bee615ca98fe1458da6c44dc7523feeaee1c3d14
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/retext/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/retext/default.nix b/pkgs/applications/editors/retext/default.nix
index 9518a3d94cce..5bd6ace5f54f 100644
--- a/pkgs/applications/editors/retext/default.nix
+++ b/pkgs/applications/editors/retext/default.nix
@@ -84,7 +84,7 @@ python3.pkgs.buildPythonApplication rec {
     cp ${toolbarIcons}/* $out/${python3.pkgs.python.sitePackages}/ReText/icons
 
     substituteInPlace $out/share/applications/me.mitya57.ReText.desktop \
-      --replace-fail "Exec=ReText-${version}.data/scripts/retext %F" "Exec=retext %F" \
+      --replace-fail "Exec=retext-${version}.data/scripts/retext %F" "Exec=retext %F" \
       --replace-fail "Icon=./ReText/icons/retext.svg" "Icon=retext"
   '';
 
