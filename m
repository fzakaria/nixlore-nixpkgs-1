From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] daggerfall-unity: Link shortcut executable to main program
Date: Sun, 26 Jan 2025 16:45:39 +0000
Message-ID: <377038.patch.8d2a943951d0@nixpkgs.nixlore.dev>
In-Reply-To: <377038@nixpkgs.nixlore.dev>
References: <377038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377038/commits/8d2a943951d004c5f460a576ed679963151a434e
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes it less likely to break if ever the program name changes.
---
 pkgs/by-name/da/daggerfall-unity/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
index 62a47919a000..941564f63728 100644
--- a/pkgs/by-name/da/daggerfall-unity/package.nix
+++ b/pkgs/by-name/da/daggerfall-unity/package.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
       desktopName = "Daggerfall Unity";
       comment = finalAttrs.meta.description;
       icon = "UnityPlayer";
-      exec = "DaggerfallUnity.x86_64";
+      exec = finalAttrs.meta.mainProgram;
       categories = [ "Game" ];
     })
   ];
