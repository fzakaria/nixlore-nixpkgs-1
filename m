From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] papirus-maia-icon-theme: fix build
Date: Fri, 27 Jun 2025 19:23:18 +0000
Message-ID: <420617.patch.fdcff36f32bc@nixpkgs.nixlore.dev>
In-Reply-To: <420617@nixpkgs.nixlore.dev>
References: <420617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420617/commits/fdcff36f32bcb3f48c24a8abafa6c2e0a36d3860
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/papirus-maia-icon-theme/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/data/icons/papirus-maia-icon-theme/default.nix b/pkgs/data/icons/papirus-maia-icon-theme/default.nix
index 3375f5668da8..4b39dc549296 100644
--- a/pkgs/data/icons/papirus-maia-icon-theme/default.nix
+++ b/pkgs/data/icons/papirus-maia-icon-theme/default.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation rec {
 
   dontDropIconThemeCache = true;
 
+  dontWrapQtApps = true;
+
   postPatch = ''
     substituteInPlace CMakeLists.txt --replace /usr "$out"
   '';
