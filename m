From: =?utf-8?q?Alexander_Aleksandrovi=C4=8D_Klimov?= <a@kli.mov>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] efivar: mark as broken if hostPlatform.is32bit
Date: Sun, 29 Jun 2025 10:49:31 +0000
Message-ID: <420958.patch.07ea40bfcfbc@nixpkgs.nixlore.dev>
In-Reply-To: <420958@nixpkgs.nixlore.dev>
References: <420958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420958/commits/07ea40bfcfbce807b39fbda0ab4e0a6dbf455b8b
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ef/efivar/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ef/efivar/package.nix b/pkgs/by-name/ef/efivar/package.nix
index 40a964bfc72c..db2384faf3d8 100644
--- a/pkgs/by-name/ef/efivar/package.nix
+++ b/pkgs/by-name/ef/efivar/package.nix
@@ -47,5 +47,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/rhboot/efivar";
     platforms = platforms.linux;
     license = licenses.lgpl21Only;
+    # See https://github.com/NixOS/nixpkgs/issues/388309
+    broken = stdenv.hostPlatform.is32bit;
   };
 }
