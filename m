From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codec2: revert mark cross as broken
Date: Sun, 08 Jun 2025 10:12:35 +0000
Message-ID: <414971.patch.f1b5c1626022@nixpkgs.nixlore.dev>
In-Reply-To: <414971@nixpkgs.nixlore.dev>
References: <414971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414971/commits/f1b5c16260223c1e90c660e597278b06f4ee2d40
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit bd00d7fafb81f19e3e831275c33d86b96cb156e3.
---
 pkgs/by-name/co/codec2/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/co/codec2/package.nix b/pkgs/by-name/co/codec2/package.nix
index b7c29445a81c..b7f5c94fbe52 100644
--- a/pkgs/by-name/co/codec2/package.nix
+++ b/pkgs/by-name/co/codec2/package.nix
@@ -84,8 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.lgpl21Only;
     platforms = platforms.unix;
     maintainers = with maintainers; [ markuskowa ];
-    # generate_codebook only built for host platform
-    broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
     pkgConfigModules = [ "codec2" ];
   };
 })
