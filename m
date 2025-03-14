From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hdr10plus_tool: remove use of with lib;
Date: Fri, 14 Mar 2025 20:28:50 +0000
Message-ID: <389931.patch.cd1f4639a282@nixpkgs.nixlore.dev>
In-Reply-To: <389931@nixpkgs.nixlore.dev>
References: <389931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389931/commits/cd1f4639a282a43b38a877ea9e82a556d47b80bc
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdr10plus_tool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hd/hdr10plus_tool/package.nix b/pkgs/by-name/hd/hdr10plus_tool/package.nix
index 215136650e39..47e95956507f 100644
--- a/pkgs/by-name/hd/hdr10plus_tool/package.nix
+++ b/pkgs/by-name/hd/hdr10plus_tool/package.nix
@@ -35,12 +35,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "CLI utility to work with HDR10+ in HEVC files.";
     homepage = "https://github.com/quietvoid/hdr10plus_tool";
     changelog = "https://github.com/quietvoid/hdr10plus_tool/releases/tag/${finalAttrs.version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ johnrtitor ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ johnrtitor ];
     mainProgram = "hdr10plus_tool";
   };
 })
