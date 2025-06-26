From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mp3blaster: fix build on darwin
Date: Thu, 26 Jun 2025 14:29:26 +0000
Message-ID: <420260.patch.8b6dc214d2d5@nixpkgs.nixlore.dev>
In-Reply-To: <420260@nixpkgs.nixlore.dev>
References: <420260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420260/commits/8b6dc214d2d5977aba83d03040402f1b045afdef
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mp3blaster/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mp/mp3blaster/package.nix b/pkgs/by-name/mp/mp3blaster/package.nix
index 0809970ade88..20932412940b 100644
--- a/pkgs/by-name/mp/mp3blaster/package.nix
+++ b/pkgs/by-name/mp/mp3blaster/package.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
     ]
     ++ lib.optionals stdenv.cc.isClang [
       "-Wno-reserved-user-defined-literal"
+      "-Wno-register"
     ]
   );
 
