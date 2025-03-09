From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lpairs2: enable parallel building
Date: Sun, 09 Mar 2025 06:46:48 +0000
Message-ID: <388383.patch.3c78d4ff8c28@nixpkgs.nixlore.dev>
In-Reply-To: <388383@nixpkgs.nixlore.dev>
References: <388383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388383/commits/3c78d4ff8c28641944fccbc54cac87fbc5f00d6c
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/lpairs2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/lp/lpairs2/package.nix b/pkgs/by-name/lp/lpairs2/package.nix
index dec57426755c..1676bf86719e 100644
--- a/pkgs/by-name/lp/lpairs2/package.nix
+++ b/pkgs/by-name/lp/lpairs2/package.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2_ttf
   ];
 
+  enableParallelBuilding = true;
+
   passthru.updateScript = directoryListingUpdater {
     inherit (finalAttrs) pname version;
     url = "https://lgames.sourceforge.io/LPairs/";
