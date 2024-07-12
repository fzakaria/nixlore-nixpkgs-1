From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] quark-goldleaf: stop overwriting maven
Date: Fri, 12 Jul 2024 14:21:28 +0000
Message-ID: <326566.patch.b7de31a3516c@nixpkgs.nixlore.dev>
In-Reply-To: <326566@nixpkgs.nixlore.dev>
References: <326566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326566/commits/b7de31a3516c5367ed10b32822cef0eb339a1109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quark-goldleaf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quark-goldleaf/package.nix b/pkgs/by-name/qu/quark-goldleaf/package.nix
index 353bca5fea9f..127ed67b1f3d 100644
--- a/pkgs/by-name/qu/quark-goldleaf/package.nix
+++ b/pkgs/by-name/qu/quark-goldleaf/package.nix
@@ -12,9 +12,8 @@
 
 let
   jdk' = jdk.override { enableJavaFX = true; };
-  maven' = maven.override { jdk = jdk'; };
 in
-maven'.buildMavenPackage rec {
+maven.buildMavenPackage rec {
   pname = "quark-goldleaf";
   version = "1.0.0";
 
@@ -38,6 +37,7 @@ maven'.buildMavenPackage rec {
     })
   ];
 
+  mvnJdk = jdk';
   mvnHash = "sha256-gA3HsQZFa2POP9cyJLb1l8t3hrJYzDowhJU+5Xl79p4=";
 
   # set fixed build timestamp for deterministic jar
