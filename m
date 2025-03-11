From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mumps_par: unmark broken on darwin platform
Date: Tue, 11 Mar 2025 17:59:02 +0000
Message-ID: <389036.patch.b0a860480cdf@nixpkgs.nixlore.dev>
In-Reply-To: <389036@nixpkgs.nixlore.dev>
References: <389036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389036/commits/b0a860480cdfb2072c72086183137edc7332167f
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mumps/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mu/mumps/package.nix b/pkgs/by-name/mu/mumps/package.nix
index c70f09d5201f..fb2fbc92ccd3 100644
--- a/pkgs/by-name/mu/mumps/package.nix
+++ b/pkgs/by-name/mu/mumps/package.nix
@@ -147,7 +147,5 @@ stdenv.mkDerivation (finalAttrs: {
       qbisi
     ];
     platforms = lib.platforms.unix;
-    # Dependency of scalapack for mpiSupport is broken on darwin platform
-    broken = mpiSupport && stdenv.hostPlatform.isDarwin;
   };
 })
