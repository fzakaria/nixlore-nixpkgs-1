From: "Kait Lam" <k@rina.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antlr: symlink jar instead of copying
Date: Mon, 04 Mar 2024 05:33:57 +0000
Message-ID: <293178.patch.b7736a1666f3@nixpkgs.nixlore.dev>
In-Reply-To: <293178@nixpkgs.nixlore.dev>
References: <293178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293178/commits/b7736a1666f33285ced1c6c8a8ef0038fd84633a
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this also allows for using the jarLocation as a standalone file without pulling in a Java runtime from the wrapper scripts.
---
 pkgs/development/tools/parsing/antlr/4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/antlr/4.nix b/pkgs/development/tools/parsing/antlr/4.nix
index a4b2034852f2..79db5301add9 100644
--- a/pkgs/development/tools/parsing/antlr/4.nix
+++ b/pkgs/development/tools/parsing/antlr/4.nix
@@ -38,7 +38,7 @@ let
 
       installPhase = ''
         mkdir -p "$out"/{share/java,bin}
-        cp "$src" "$out/share/java/antlr-${version}-complete.jar"
+        ln -s "$src" "$out/share/java/antlr-${version}-complete.jar"
 
         echo "#! ${stdenv.shell}" >> "$out/bin/antlr"
         echo "'${jre}/bin/java' -cp '$out/share/java/antlr-${version}-complete.jar:$CLASSPATH' -Xmx500M org.antlr.v4.Tool \"\$@\"" >> "$out/bin/antlr"
@@ -58,7 +58,7 @@ let
 
       passthru = {
         inherit runtime;
-        jarLocation = "${antlr}/share/java/antlr-${version}-complete.jar";
+        jarLocation = antlr.src;
       };
 
       meta = with lib; {
