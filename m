From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathgl: mark cross as broken
Date: Thu, 10 Apr 2025 07:52:58 +0000
Message-ID: <397608.patch.4fa5b123f40c@nixpkgs.nixlore.dev>
In-Reply-To: <397608@nixpkgs.nixlore.dev>
References: <397608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397608/commits/4fa5b123f40c00ab31581054be8838b0dd4419d1
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mathgl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/mathgl/package.nix b/pkgs/by-name/ma/mathgl/package.nix
index 45095e7f2bf7..9495fe9b4afd 100644
--- a/pkgs/by-name/ma/mathgl/package.nix
+++ b/pkgs/by-name/ma/mathgl/package.nix
@@ -35,5 +35,7 @@ stdenv.mkDerivation rec {
     ];
     platforms = platforms.linux;
     maintainers = [ maintainers.GabrielDougherty ];
+    # build tool make_bin is built for host
+    broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   };
 }
