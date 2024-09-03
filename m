From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rutorrent: 4.3.8 -> 5.1.1
Date: Tue, 03 Sep 2024 16:15:37 +0000
Message-ID: <339286.patch.c80280682b5d@nixpkgs.nixlore.dev>
In-Reply-To: <339286@nixpkgs.nixlore.dev>
References: <339286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339286/commits/c80280682b5dd3cca252bd0343e3c5f962091e89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rutorrent/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rutorrent/package.nix b/pkgs/by-name/ru/rutorrent/package.nix
index 86d99f7a2532..43267de48b82 100644
--- a/pkgs/by-name/ru/rutorrent/package.nix
+++ b/pkgs/by-name/ru/rutorrent/package.nix
@@ -2,18 +2,20 @@
 
 stdenv.mkDerivation rec {
   pname = "rutorrent";
-  version = "4.3.8";
+  version = "5.1.1";
 
   src = fetchFromGitHub {
     owner = "Novik";
     repo = "ruTorrent";
-    rev = "v${version}";
-    hash = "sha256-1JENw3JByrtzygSXov5Q0tTLrSzJnchYaS9SllXFOds=";
+    tag = "v${version}";
+    hash = "sha256-QFxeOUtHIKKAhw8rQRYcGK0eay3dIWKNh4ST582EMYU=";
   };
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/
     cp -r . $out/
+    runHook postInstall;
   '';
 
   meta = with lib; {
