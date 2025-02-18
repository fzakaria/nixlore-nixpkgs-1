From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] plasma-panel-colorizer: ensure gdbus works as a fallback
Date: Tue, 18 Feb 2025 22:54:40 +0000
Message-ID: <383192.patch.4a642c12b1ec@nixpkgs.nixlore.dev>
In-Reply-To: <383192@nixpkgs.nixlore.dev>
References: <383192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383192/commits/4a642c12b1ecf6e1ff22e7bc994036545cc3c5ab
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasma-panel-colorizer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
index 6b3b166370c3..2fd60a3c8f59 100644
--- a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
+++ b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [ kdePackages.plasma-desktop ];
-
+  propagatedUserEnvPkgs = [ glib ];
   dontWrapQtApps = true;
   strictDeps = true;
 
