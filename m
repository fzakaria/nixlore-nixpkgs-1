From: "yuri_potatoq" <yuri.ylr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix(maelstrom-clj): use --suffix to runtime environment vars
Date: Sat, 22 Feb 2025 22:11:01 +0000
Message-ID: <384353.patch.2854307464ec@nixpkgs.nixlore.dev>
In-Reply-To: <384353@nixpkgs.nixlore.dev>
References: <384353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384353/commits/2854307464ec658b6b952c10ba091ed22547fd70
X-GitHub-Login: yuri-potatoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maelstrom-clj/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/maelstrom-clj/package.nix b/pkgs/by-name/ma/maelstrom-clj/package.nix
index be251bcabe68..b1c507b9875f 100644
--- a/pkgs/by-name/ma/maelstrom-clj/package.nix
+++ b/pkgs/by-name/ma/maelstrom-clj/package.nix
@@ -28,7 +28,8 @@ stdenv.mkDerivation rec {
     makeWrapper ${jdk}/bin/java $out/bin/maelstrom \
       --add-flags -Djava.awt.headless=true \
       --add-flags "-jar $out/lib/maelstrom.jar" \
-      --set PATH ${lib.makeBinPath runtimeDependencies}
+      --set PATH ${lib.makeBinPath runtimeDependencies} \
+      --suffix PATH : $PATH
 
     runHook postInstall
   '';
