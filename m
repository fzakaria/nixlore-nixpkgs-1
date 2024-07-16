From: "Nishimara" <admin@abdulakh.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zapret: remove config and it's sourcing
Date: Tue, 16 Jul 2024 14:54:35 +0000
Message-ID: <327675.patch.4dc6f53ed19f@nixpkgs.nixlore.dev>
In-Reply-To: <327675@nixpkgs.nixlore.dev>
References: <327675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327675/commits/4dc6f53ed19fc8e8ce45eb07f61aba43dc59ccfd
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapret/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/za/zapret/package.nix b/pkgs/by-name/za/zapret/package.nix
index 10954addb132..4bbc3e080523 100644
--- a/pkgs/by-name/za/zapret/package.nix
+++ b/pkgs/by-name/za/zapret/package.nix
@@ -46,10 +46,8 @@ stdenv.mkDerivation {
     cp $src/init.d/sysv/zapret $out/usr/share/zapret/init.d/sysv/init.d
 
     substituteInPlace $out/usr/share/zapret/init.d/sysv/functions \
-      --replace "ZAPRET_BASE=\$(readlink -f \"\$EXEDIR/../..\")" "ZAPRET_BASE=$out/usr/share/zapret"
-
-    # i think the most of it can be overrided by env
-    cp $src/config $out/usr/share/zapret
+      --replace "ZAPRET_BASE=\$(readlink -f \"\$EXEDIR/../..\")" "ZAPRET_BASE=$out/usr/share/zapret" \
+      --replace ". \"\$ZAPRET_BASE/config\"" ""
 
     cp -r $src/docs/* $out/usr/share/docs
 
