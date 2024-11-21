From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] Update pkgs/by-name/ur/urh/package.nix
Date: Thu, 21 Nov 2024 16:16:25 +0000
Message-ID: <357930.patch.ed052e8ac2f5@nixpkgs.nixlore.dev>
In-Reply-To: <357930@nixpkgs.nixlore.dev>
References: <357930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357930/commits/ed052e8ac2f585b9329c52d3db195843cf831c65
X-GitHub-Login: pawsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urh/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ur/urh/package.nix b/pkgs/by-name/ur/urh/package.nix
index a4e824e6e3ad..8643ca9e7607 100644
--- a/pkgs/by-name/ur/urh/package.nix
+++ b/pkgs/by-name/ur/urh/package.nix
@@ -31,8 +31,12 @@ python3Packages.buildPythonApplication rec {
   # dont double wrap
   # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-double-wrapped
   dontWrapGApps = true;
+  dontWrapQtApps = true;
   preFixup = ''
-    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    makeWrapperArgs+=(
+      ''${gappsWrapperArgs[@]}
+      ''${qtWrapperArgs[@]}
+    )
   '';
 
   doCheck = false;
