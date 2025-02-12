From: "Patrick Hofmann" <git@hfmnn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Update pkgs/by-name/zo/zoho-mail/package.nix
Date: Wed, 12 Feb 2025 08:10:39 +0000
Message-ID: <381390.patch.d5f0a84936e2@nixpkgs.nixlore.dev>
In-Reply-To: <381390@nixpkgs.nixlore.dev>
References: <381390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381390/commits/d5f0a84936e2aaebc2d54899168ebc02634b7c8a
X-GitHub-Login: pahofmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/zo/zoho-mail/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
index e9e6ca7dabd6..80181b15a5f5 100644
--- a/pkgs/by-name/zo/zoho-mail/package.nix
+++ b/pkgs/by-name/zo/zoho-mail/package.nix
@@ -55,8 +55,12 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin/
-    dpkg -x $src $out/bin/
-    cd $out
+    dpkg -x $src $out/
+    ln -s "$out/opt/Zoho Mail - Desktop/zoho-mail-desktop" $out/bin/zoho-mail-desktop
+    mv $out/usr/share $out/
+    rmdir $out/usr
+    substituteInPlace $out/share/zoho-mail-desktop.desktop \
+      --replace-fail 'Exec="/opt/Zoho Mail - Desktop/zoho-mail-desktop" %U' 'Exec=zoho-mail-desktop %U'
     runHook postInstall
   '';
 
