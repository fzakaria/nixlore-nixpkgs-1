From: "Youwen Wu" <youwenw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] manga-tui: add update script
Date: Thu, 07 Nov 2024 12:23:28 +0000
Message-ID: <354218.patch.4b5c4fb1c121@nixpkgs.nixlore.dev>
In-Reply-To: <354218@nixpkgs.nixlore.dev>
References: <354218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354218/commits/4b5c4fb1c121d56f81ca0cae7acfae6f098b7aaf
X-GitHub-Login: yadokani389
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manga-tui/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/manga-tui/package.nix b/pkgs/by-name/ma/manga-tui/package.nix
index ddcf42659eae..81fddfde4874 100644
--- a/pkgs/by-name/ma/manga-tui/package.nix
+++ b/pkgs/by-name/ma/manga-tui/package.nix
@@ -8,6 +8,7 @@
   sqlite,
   stdenv,
   darwin,
+  nix-update-script,
 }:
 let
   version = "0.4.0";
@@ -60,4 +61,6 @@ rustPlatform.buildRustPackage {
     ];
     mainProgram = "manga-tui";
   };
+
+  passthru.updateScript = nix-update-script { };
 }
