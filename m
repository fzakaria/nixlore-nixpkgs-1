From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] geteduroam-cli: make use of finalAttrs
Date: Mon, 21 Apr 2025 09:45:07 +0000
Message-ID: <400499.patch.fa579770354c@nixpkgs.nixlore.dev>
In-Reply-To: <400499@nixpkgs.nixlore.dev>
References: <400499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400499/commits/fa579770354c0b79877e88e65e5e04d51bfa229b
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geteduroam-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ge/geteduroam-cli/package.nix b/pkgs/by-name/ge/geteduroam-cli/package.nix
index 60a000488a20..f9e6f4dfa4cc 100644
--- a/pkgs/by-name/ge/geteduroam-cli/package.nix
+++ b/pkgs/by-name/ge/geteduroam-cli/package.nix
@@ -5,14 +5,14 @@
   versionCheckHook,
   nix-update-script,
 }:
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "geteduroam-cli";
   version = "0.8";
 
   src = fetchFromGitHub {
     owner = "geteduroam";
     repo = "linux-app";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-2iAvE38r3iwulBqW+rrbrpNVgQlDhhcVUsjZSOT5P1A=";
   };
 
@@ -40,6 +40,6 @@ buildGoModule rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ viperML ];
     platforms = lib.platforms.linux;
-    changelog = "https://github.com/geteduroam/linux-app/releases/tag/${version}";
+    changelog = "https://github.com/geteduroam/linux-app/releases/tag/${finalAttrs.version}";
   };
-}
+})
