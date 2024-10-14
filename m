From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] localsend: remove absolute path in desktop entry
Date: Mon, 14 Oct 2024 17:50:36 +0000
Message-ID: <348584.patch.61ea44d29201@nixpkgs.nixlore.dev>
In-Reply-To: <348584@nixpkgs.nixlore.dev>
References: <348584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348584/commits/61ea44d292019265bb417fa2de4e967d289b8a13
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses https://github.com/NixOS/nixpkgs/issues/308324
---
 pkgs/by-name/lo/localsend/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
index 46715ac5e849..e869c550b54a 100644
--- a/pkgs/by-name/lo/localsend/package.nix
+++ b/pkgs/by-name/lo/localsend/package.nix
@@ -47,12 +47,11 @@ let
       done
       mkdir -p $out/share/applications
       cp $desktopItem/share/applications/*.desktop $out/share/applications
-      substituteInPlace $out/share/applications/*.desktop --subst-var out
     '';
 
     desktopItem = makeDesktopItem {
       name = "LocalSend";
-      exec = "@out@/bin/localsend_app";
+      exec = "localsend_app";
       icon = "localsend";
       desktopName = "LocalSend";
       startupWMClass = "localsend_app";
