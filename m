From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] emojipick: reword buildInputs
Date: Mon, 07 Oct 2024 15:17:05 +0000
Message-ID: <347110.patch.c59c18f8664b@nixpkgs.nixlore.dev>
In-Reply-To: <347110@nixpkgs.nixlore.dev>
References: <347110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347110/commits/c59c18f8664b7059daa5b9b342c03676362d3847
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/emojipick/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/emojipick/default.nix b/pkgs/applications/misc/emojipick/default.nix
index 5102b14dee3b..42c7bed624a7 100644
--- a/pkgs/applications/misc/emojipick/default.nix
+++ b/pkgs/applications/misc/emojipick/default.nix
@@ -52,7 +52,8 @@ stdenvNoCC.mkDerivation {
     python3
     xclip
     libnotify
-  ] ++ (if emojipick-use-rofi then [rofi] else [dmenu]);
+    (if emojipick-use-rofi then rofi else dmenu)
+  ];
 
   strictDeps = true;
 
