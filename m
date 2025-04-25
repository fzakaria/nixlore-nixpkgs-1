From: "ch4og" <mitanick@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alloy: use bash variable to fix overriding
Date: Fri, 25 Apr 2025 12:18:14 +0000
Message-ID: <401731.patch.24d77f089e32@nixpkgs.nixlore.dev>
In-Reply-To: <401731@nixpkgs.nixlore.dev>
References: <401731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401731/commits/24d77f089e3284dc0d955dabd88cd113b104c202
X-GitHub-Login: ch4og
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/alloy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/alloy/default.nix b/pkgs/development/tools/alloy/default.nix
index 0786c3cb6e56..312d10a60c62 100644
--- a/pkgs/development/tools/alloy/default.nix
+++ b/pkgs/development/tools/alloy/default.nix
@@ -37,7 +37,7 @@ let
 
       buildCommand = ''
         jar=$out/share/alloy/${pname}.jar
-        install -Dm644 ${src} $jar
+        install -Dm644 $src $jar
 
         mkdir -p $out/bin
         makeWrapper ${jre}/bin/java $out/bin/${pname} --add-flags \
