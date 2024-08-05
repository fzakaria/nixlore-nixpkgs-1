From: "RemcoSchrijver" <remco.schrijver@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nomachine-client: Fixed copy steps for client
Date: Mon, 05 Aug 2024 19:49:15 +0000
Message-ID: <332551.patch.ac93053bfb2b@nixpkgs.nixlore.dev>
In-Reply-To: <332551@nixpkgs.nixlore.dev>
References: <332551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332551/commits/ac93053bfb2bdd95b5673646b4093d5f1abffb05
X-GitHub-Login: RemcoSchrijver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/nomachine-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/nomachine-client/default.nix b/pkgs/tools/admin/nomachine-client/default.nix
index 4e709b4c0b11..b9caad09f2c9 100644
--- a/pkgs/tools/admin/nomachine-client/default.nix
+++ b/pkgs/tools/admin/nomachine-client/default.nix
@@ -56,10 +56,10 @@ in
 
       mkdir $out/share/applications
       cp share/applnk/player/xdg/*.desktop $out/share/applications/
-      cp share/applnk/client/xdg-mime/*.desktop $out/share/applications/
+      cp share/applnk/runner/xdg-mime/*.desktop $out/share/applications/
 
       mkdir -p $out/share/mime/packages
-      cp share/applnk/client/xdg-mime/*.xml $out/share/mime/packages/
+      cp share/applnk/runner/xdg-mime/*.xml $out/share/mime/packages/
 
       for i in $out/share/applications/*.desktop; do
         substituteInPlace "$i" --replace /usr/NX/bin $out/bin
