From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] augeas: disable parallel building
Date: Mon, 28 Apr 2025 08:06:42 +0000
Message-ID: <402469.patch.65bcc82e40ab@nixpkgs.nixlore.dev>
In-Reply-To: <402469@nixpkgs.nixlore.dev>
References: <402469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402469/commits/65bcc82e40abda9c0a0f36f0a80bb364b53a5fc6
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra uses -j2 and was not affected.
---
 pkgs/by-name/au/augeas/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/augeas/package.nix b/pkgs/by-name/au/augeas/package.nix
index 7c735901a4d9..7f1dc2d14381 100644
--- a/pkgs/by-name/au/augeas/package.nix
+++ b/pkgs/by-name/au/augeas/package.nix
@@ -45,7 +45,8 @@ stdenv.mkDerivation rec {
     libxml2
   ];
 
-  enableParallelBuilding = true;
+  # Makefile doesn't specify dependencies on parser.h correctly
+  enableParallelBuilding = false;
 
   doCheck = true;
 
