From: "Rouven Seifert" <rouven@rfive.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sope: add missing libpq.so dependency
Date: Sun, 13 Jul 2025 11:15:27 +0000
Message-ID: <424804.patch.ba671a0c0803@nixpkgs.nixlore.dev>
In-Reply-To: <424804@nixpkgs.nixlore.dev>
References: <424804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424804/commits/ba671a0c0803807f925511b288c361d89267faee
X-GitHub-Login: rouven0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sope/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
index 620239166bad..3ce08eb745fd 100644
--- a/pkgs/by-name/so/sope/package.nix
+++ b/pkgs/by-name/so/sope/package.nix
@@ -68,6 +68,10 @@ clangStdenv.mkDerivation rec {
   postInstall = ''
     mkdir -p $out/share/GNUstep/Makefiles
     find /build/Makefiles -mindepth 1 -maxdepth 1 -not -type l -exec cp -r '{}' $out/share/GNUstep/Makefiles \;
+
+    patchelf $out/lib/GNUstep/GDLAdaptors-*/PostgreSQL.gdladaptor/PostgreSQL \
+      --add-needed libpq.so \
+      --add-rpath ${lib.makeLibraryPath [ libpq ]}
   '';
 
   meta = {
