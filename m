From: "linuxissuper" <m+nix@linuxistcool.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meteo-qt: add .desktop file
Date: Sat, 30 Nov 2024 04:42:09 +0000
Message-ID: <360300.patch.f22dff8ac845@nixpkgs.nixlore.dev>
In-Reply-To: <360300@nixpkgs.nixlore.dev>
References: <360300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360300/commits/f22dff8ac8456df5df6e02b7ac4bc9629b4073a4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
(cherry picked from commit 167244df67f9e0e77990ebce73c809a169021788)
---
 pkgs/by-name/me/meteo-qt/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/me/meteo-qt/package.nix b/pkgs/by-name/me/meteo-qt/package.nix
index 33df8b4095b5..66b70d6638b7 100644
--- a/pkgs/by-name/me/meteo-qt/package.nix
+++ b/pkgs/by-name/me/meteo-qt/package.nix
@@ -29,6 +29,10 @@ python3Packages.buildPythonApplication rec {
     pyqt5
   ];
 
+  postFixup = ''
+    mv $out/${python3Packages.python.sitePackages}/usr/share $out/share
+  '';
+
   pythonImportsCheck = [ "meteo_qt" ];
 
   makeWrapperArgs = [ "\${qtWrapperArgs[@]}" ];
