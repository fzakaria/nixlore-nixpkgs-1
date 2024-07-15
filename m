From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snes9x: enableParallelBuilding = true
Date: Mon, 15 Jul 2024 14:05:56 +0000
Message-ID: <327379.patch.516ed1c72c0c@nixpkgs.nixlore.dev>
In-Reply-To: <327379@nixpkgs.nixlore.dev>
References: <327379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327379/commits/516ed1c72c0cf1fdf9f45c6b478f25b097346f73
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snes9x/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sn/snes9x/package.nix b/pkgs/by-name/sn/snes9x/package.nix
index 5ddcbeef7459..e125d3ee9eb9 100644
--- a/pkgs/by-name/sn/snes9x/package.nix
+++ b/pkgs/by-name/sn/snes9x/package.nix
@@ -102,6 +102,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  enableParallelBuilding = true;
+
   meta = let
     interface = if withGtk then "GTK" else "X11";
   in
