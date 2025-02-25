From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cosmic-icons: replace `rev` with `tag`
Date: Tue, 25 Feb 2025 17:48:39 +0000
Message-ID: <385069.patch.d822472abee2@nixpkgs.nixlore.dev>
In-Reply-To: <385069@nixpkgs.nixlore.dev>
References: <385069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385069/commits/d822472abee27ca4c9732ad6c83b88c32175da65
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-icons/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-icons/package.nix b/pkgs/by-name/co/cosmic-icons/package.nix
index bc883123b66a..471ebe7cf478 100644
--- a/pkgs/by-name/co/cosmic-icons/package.nix
+++ b/pkgs/by-name/co/cosmic-icons/package.nix
@@ -7,14 +7,14 @@
   hicolor-icon-theme,
   nix-update-script,
 }:
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cosmic-icons";
   version = "1.0.0-alpha.6";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-icons";
-    rev = "epoch-1.0.0-alpha.6";
+    tag = "epoch-${finalAttrs.version}";
     hash = "sha256-j5H2+BOWxq2jShN15QCvj9rY6OK+vlUbyR9R07Ka2rA=";
   };
 
@@ -48,4 +48,4 @@ stdenvNoCC.mkDerivation {
     ];
     maintainers = with lib.maintainers; [ a-kenji ];
   };
-}
+})
