From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] xine-lib: set strictDeps to true
Date: Mon, 09 Sep 2024 16:37:21 +0000
Message-ID: <340813.patch.d24640b9dd6c@nixpkgs.nixlore.dev>
In-Reply-To: <340813@nixpkgs.nixlore.dev>
References: <340813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340813/commits/d24640b9dd6c71ddcaa72fe20464d6ff81d10323
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xine-lib/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xi/xine-lib/package.nix b/pkgs/by-name/xi/xine-lib/package.nix
index 426d5a6c1363..64a2b003892d 100644
--- a/pkgs/by-name/xi/xine-lib/package.nix
+++ b/pkgs/by-name/xi/xine-lib/package.nix
@@ -79,9 +79,11 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb
   ];
 
+  env.NIX_LDFLAGS = "-lxcb-shm";
+
   enableParallelBuilding = true;
 
-  env.NIX_LDFLAGS = "-lxcb-shm";
+  strictDeps = true;
 
   meta = {
     homepage = "https://xine.sourceforge.net/";
