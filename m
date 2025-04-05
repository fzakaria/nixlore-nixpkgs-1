From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lgogdownloader: enable build on `aarch64-darwin` when enableGui is disabled
Date: Sat, 05 Apr 2025 11:26:35 +0000
Message-ID: <396299.patch.c24457190160@nixpkgs.nixlore.dev>
In-Reply-To: <396299@nixpkgs.nixlore.dev>
References: <396299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396299/commits/c24457190160f157d5ebf9155ae7f26316146cb6
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lg/lgogdownloader/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lg/lgogdownloader/package.nix b/pkgs/by-name/lg/lgogdownloader/package.nix
index da559b62daaa..3a21661f4ee7 100644
--- a/pkgs/by-name/lg/lgogdownloader/package.nix
+++ b/pkgs/by-name/lg/lgogdownloader/package.nix
@@ -63,7 +63,9 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "lgogdownloader";
     homepage = "https://github.com/Sude-/lgogdownloader";
     license = lib.licenses.wtfpl;
+    # qtbase requires a sandbox profile with read access to /usr/share/icu.
+    # To prevent build failures in CI, we disable Darwin support when the GUI is enabled.
+    platforms = lib.platforms.linux ++ lib.optionals (!enableGui) lib.platforms.darwin;
     maintainers = with lib.maintainers; [ _0x4A6F ];
-    platforms = lib.platforms.linux;
   };
 })
