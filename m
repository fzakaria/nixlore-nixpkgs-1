From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] calligraphy: add update-script
Date: Fri, 27 Jun 2025 00:00:21 +0000
Message-ID: <420378.patch.522b70138fcd@nixpkgs.nixlore.dev>
In-Reply-To: <420378@nixpkgs.nixlore.dev>
References: <420378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420378/commits/522b70138fcde6c6726a862bf125aeeefcb02759
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calligraphy/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/calligraphy/package.nix b/pkgs/by-name/ca/calligraphy/package.nix
index c2068130393f..945dc7fd33ce 100644
--- a/pkgs/by-name/ca/calligraphy/package.nix
+++ b/pkgs/by-name/ca/calligraphy/package.nix
@@ -9,6 +9,7 @@
   wrapGAppsHook4,
   desktop-file-utils,
   libadwaita,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -46,6 +47,8 @@ python3Packages.buildPythonApplication rec {
 
   makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "GTK tool turning text into ASCII banners";
     homepage = "https://calligraphy.geopjr.dev";
