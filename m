From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] artalk: rename mainProgram
Date: Thu, 30 May 2024 13:24:39 +0000
Message-ID: <315892.patch.c592767c5c2c@nixpkgs.nixlore.dev>
In-Reply-To: <315892@nixpkgs.nixlore.dev>
References: <315892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315892/commits/c592767c5c2cde853893361667d394a71e79a365
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/ar/artalk/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/artalk/package.nix b/pkgs/by-name/ar/artalk/package.nix
index 63edf4852b5a..a6121762400c 100644
--- a/pkgs/by-name/ar/artalk/package.nix
+++ b/pkgs/by-name/ar/artalk/package.nix
@@ -31,11 +31,18 @@ buildGoModule rec {
     "-X github.com/ArtalkJS/Artalk/internal/config.Version=${version}"
     "-X github.com/ArtalkJS/Artalk/internal/config.CommitHash=${version}"
   ];
+
   preBuild = ''
     tar -xzf ${web}
     cp -r ./artalk_ui/* ./public
   '';
 
+  postInstall = ''
+    # work around case insensitive file systems
+    mv $out/bin/Artalk $out/bin/artalk.tmp
+    mv $out/bin/artalk.tmp $out/bin/artalk
+  '';
+
   passthru.tests = {
     version = testers.testVersion { package = artalk; };
   };
@@ -45,6 +52,6 @@ buildGoModule rec {
     homepage = "https://github.com/ArtalkJS/Artalk";
     license = licenses.mit;
     maintainers = with maintainers; [ moraxyc ];
-    mainProgram = "Artalk";
+    mainProgram = "artalk";
   };
 }
