From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.26.2
Date: Fri, 19 Jul 2024 23:23:24 +0000
Message-ID: <286658.c2240622742@nixpkgs.nixlore.dev>
In-Reply-To: <286658@nixpkgs.nixlore.dev>
References: <286658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286658#issuecomment-2240622742
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and after this patch it works fine

```diff
diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
index 3c8a8a1e4e32..a871a1574759 100644
--- a/pkgs/by-name/pk/pkl/package.nix
+++ b/pkgs/by-name/pk/pkl/package.nix
@@ -3,7 +3,6 @@
 , gradle
 , lib
 , fetchFromGitHub
-, jre
 , git
 }:
 stdenv.mkDerivation rec {
@@ -34,10 +33,6 @@ stdenv.mkDerivation rec {
     gradle
   ];
 
-  buildInputs = [
-    jre
-  ];
-
   mitmCache = gradle.fetchDeps {
     inherit pname;
     data = ./deps.json;
@@ -57,7 +52,9 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p "$out/bin"
-    install -Dm755 "./pkl-cli/build/executable/jpkl" "$out/bin/pkl"
+    head -n2 ./pkl-cli/build/executable/jpkl | sed 's%java%${jdk17}/bin/java%' > "$out/bin/pkl"
+    tail -n+3 ./pkl-cli/build/executable/jpkl >> "$out/bin/pkl"
+    chmod 755 "$out/bin/pkl"
   '';
 
   meta = with lib; {
```
