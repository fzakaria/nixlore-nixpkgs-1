From: "Rishik Yalamanchili" <73787402+Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ivm: Add update script, tag in src, rev -> finalAttr
Date: Fri, 28 Mar 2025 10:51:07 +0000
Message-ID: <393968.patch.5aa5cf90ce13@nixpkgs.nixlore.dev>
In-Reply-To: <393968@nixpkgs.nixlore.dev>
References: <393968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393968/commits/5aa5cf90ce13bbece4f72945db841c81705d4d59
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/ivm/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/iv/ivm/package.nix b/pkgs/by-name/iv/ivm/package.nix
index 532483df6915..0b77216beae2 100644
--- a/pkgs/by-name/iv/ivm/package.nix
+++ b/pkgs/by-name/iv/ivm/package.nix
@@ -10,16 +10,17 @@
   libz,
   libxml2,
   ncurses,
+  nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttr: {
   pname = "ivm";
   version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "inko-lang";
     repo = "ivm";
-    rev = "v${version}";
+    tag = "v${finalAttr.version}";
     hash = "sha256-pqqUvHK6mPrK1Mir2ILANxtih9OrAKDJPE0nRWc5JOY=";
   };
 
@@ -53,12 +54,14 @@ rustPlatform.buildRustPackage rec {
       }
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Cross-platform Inko version manager";
     homepage = "https://github.com/inko-lang/ivm";
     license = lib.licenses.mpl20;
-    maintainers = [ lib.maintainers.feathecutie ];
+    maintainers = [ lib.maintainers.feathecutie ] ++ lib.teams.ngi.members;
     platforms = lib.platforms.unix;
     mainProgram = "ivm";
   };
-}
+})
