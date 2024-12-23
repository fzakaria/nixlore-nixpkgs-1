From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tesseract: ensure fixupPhase is run, e.g. ensuring library codesigning on darwin
Date: Mon, 23 Dec 2024 09:51:34 +0000
Message-ID: <367588.patch.9ae41519f995@nixpkgs.nixlore.dev>
In-Reply-To: <367588@nixpkgs.nixlore.dev>
References: <367588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367588/commits/9ae41519f9959ac23a28f2623c182cfe034e1a13
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c1a3a2f36e352e637fc193beb88d60b0e4f71802)
---
 pkgs/applications/graphics/tesseract/wrapper.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/tesseract/wrapper.nix b/pkgs/applications/graphics/tesseract/wrapper.nix
index 59686e3251f2..47398b88c80a 100644
--- a/pkgs/applications/graphics/tesseract/wrapper.nix
+++ b/pkgs/applications/graphics/tesseract/wrapper.nix
@@ -18,7 +18,9 @@ let
 
     nativeBuildInputs = [ makeWrapper ];
 
-    buildCommand = ''
+    phases = [ "buildPhase" "fixupPhase" ];
+
+    buildPhase = ''
       makeWrapper {$tesseractBase,$out}/bin/tesseract --set-default TESSDATA_PREFIX $out/share/tessdata
 
       # Recursively link include, share
