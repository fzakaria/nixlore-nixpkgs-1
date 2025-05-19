From: "Xano-verse" <alexcdelg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] sxwm: removed sxwm package This package is now in pkgs/by-name/sx as recommended by the error in my previous PR
Date: Mon, 19 May 2025 12:09:47 +0000
Message-ID: <408696.patch.f4569c616955@nixpkgs.nixlore.dev>
In-Reply-To: <408696@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696/commits/f4569c6169552940ad848ed75df8653f1e5fae68
X-GitHub-Login: xan-verse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/sxwm/default.nix          | 37 -------------------
 1 file changed, 37 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/sxwm/default.nix

diff --git a/pkgs/applications/window-managers/sxwm/default.nix b/pkgs/applications/window-managers/sxwm/default.nix
deleted file mode 100644
index 4d17cae1a9b0..000000000000
--- a/pkgs/applications/window-managers/sxwm/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-	lib,
-	stdenv,
-	fetchFromGitHub,
-	libX11,
-	libXinerama,
-	libXcursor,
-}:
-
-stdenv.mkDerivation rec {
-	pname = "sxwm";
-	version = "1.5";
-
-	src = fetchFromGitHub {
-		owner = "uint23";
-		repo = "sxwm";
-		rev = "v${version}";
-		sha256 = "sha256-CMqVAHrW5oluTmB/DHg65wf8NCSX5fksH/L+GQXZV+o=";
-	};
-
-	buildInputs = [
-		libX11
-		libXinerama
-		libXcursor
-	];
-
-	installPhase = "make install PREFIX=$out";
-
-	meta = with lib; {
-		homepage = "https://github.com/uint23/sxwm";
-		description = "Minimal. Fast. Configurable. Tiling Window Manager for X11";
-		license = licenses.mit;
-		maintainers = [ maintainers.Xano-verse ];
-		platforms = platforms.unix;
-	};
-}	
-	
