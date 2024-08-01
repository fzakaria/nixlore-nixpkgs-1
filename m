From: "Nishimara" <admin@abdulakh.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zapret: create blank config
Date: Thu, 01 Aug 2024 12:54:58 +0000
Message-ID: <331523.patch.936bc73caaba@nixpkgs.nixlore.dev>
In-Reply-To: <331523@nixpkgs.nixlore.dev>
References: <331523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331523/commits/936bc73caaba88e3166d2cc92a5ec27209b452a9
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapret/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/za/zapret/package.nix b/pkgs/by-name/za/zapret/package.nix
index 4bbc3e080523..ef272bc67f24 100644
--- a/pkgs/by-name/za/zapret/package.nix
+++ b/pkgs/by-name/za/zapret/package.nix
@@ -47,7 +47,8 @@ stdenv.mkDerivation {
 
     substituteInPlace $out/usr/share/zapret/init.d/sysv/functions \
       --replace "ZAPRET_BASE=\$(readlink -f \"\$EXEDIR/../..\")" "ZAPRET_BASE=$out/usr/share/zapret" \
-      --replace ". \"\$ZAPRET_BASE/config\"" ""
+
+    touch $out/usr/share/zapret/config
 
     cp -r $src/docs/* $out/usr/share/docs
 
