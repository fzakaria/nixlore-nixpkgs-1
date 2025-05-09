From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] savvycan: fix installation on darwin
Date: Fri, 09 May 2025 02:09:41 +0000
Message-ID: <405447.patch.99b679d4b41b@nixpkgs.nixlore.dev>
In-Reply-To: <405447@nixpkgs.nixlore.dev>
References: <405447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405447/commits/99b679d4b41b5a11e7553b44bb011bb7d34f4e37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/savvycan/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sa/savvycan/package.nix b/pkgs/by-name/sa/savvycan/package.nix
index 34f7d95d92e5..210bf16bbbed 100644
--- a/pkgs/by-name/sa/savvycan/package.nix
+++ b/pkgs/by-name/sa/savvycan/package.nix
@@ -29,6 +29,12 @@ stdenv.mkDerivation rec {
     qt5.wrapQtAppsHook
   ];
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    mv $out/bin/SavvyCAN.app $out/Applications
+    ln -s $out/Applications/SavvyCAN.app/Contents/MacOS/SavvyCAN $out/bin/SavvyCAN
+  '';
+
   meta = with lib; {
     description = "QT based cross platform canbus tool";
     homepage = "https://savvycan.com/";
