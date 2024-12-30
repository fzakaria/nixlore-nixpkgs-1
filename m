From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lz4json: init at 2-unstable-2019-12-29
Date: Mon, 30 Dec 2024 08:11:27 +0000
Message-ID: <327009.c2565151939@nixpkgs.nixlore.dev>
In-Reply-To: <327009@nixpkgs.nixlore.dev>
References: <327009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327009#issuecomment-2565151939
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more suggestions. I can merge after you apply them.
```diff
diff --git a/pkgs/by-name/lz/lz4json/package.nix b/pkgs/by-name/lz/lz4json/package.nix
index de10a46c78e8..95a588a09f97 100644
--- a/pkgs/by-name/lz/lz4json/package.nix
+++ b/pkgs/by-name/lz/lz4json/package.nix
@@ -7,9 +7,9 @@
 }:
 
 stdenv.mkDerivation {
-
   pname = "lz4json";
   version = "2-unstable-2019-12-29";
+
   src = fetchFromGitHub {
     owner = "andikleen";
     repo = "lz4json";
@@ -17,20 +17,28 @@ stdenv.mkDerivation {
     sha256 = "sha256-rLjJ7qy7Tx0htW1VxrfCCqVbC6jNCr9H2vdDAfosxCA=";
   };
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
   buildInputs = [
     lz4
-    pkg-config
   ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     install -D lz4jsoncat $out/bin/lz4jsoncat
+
+    runHook postInstall
   '';
 
   meta = {
     description = "LZ4 JSON compressor for Mozilla proprietary format";
     homepage = "https://github.com/andikleen/lz4json";
-    license = lib.licenses.unfree;
+    license = lib.licenses.bsd2;
     maintainers = [ lib.maintainers.afermg ];
+    mainProgram = "lz4jsoncat";
   };
 }
```
