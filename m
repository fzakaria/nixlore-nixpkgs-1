From: "Youwen Wu" <youwenw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] manga-tui: add update script
Date: Sat, 02 Nov 2024 07:01:40 +0000
Message-ID: <353060.patch.9615e31ef4eb@nixpkgs.nixlore.dev>
In-Reply-To: <353060@nixpkgs.nixlore.dev>
References: <353060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353060/commits/9615e31ef4eb6874f3d638b96e683b252177b26b
X-GitHub-Login: youwen5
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
