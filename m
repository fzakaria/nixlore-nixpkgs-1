From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/85] hddtemp: change `${pname}` to string literal
Date: Tue, 20 Aug 2024 23:29:33 +0000
Message-ID: <336195.patch.6a460c610d26@nixpkgs.nixlore.dev>
In-Reply-To: <336195@nixpkgs.nixlore.dev>
References: <336195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336195/commits/6a460c610d260d4d29fd93ed34b1dc7de5a2c549
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hddtemp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/hddtemp/default.nix b/pkgs/tools/misc/hddtemp/default.nix
index 3bdd7e84f3ab..beaa9018d2bf 100644
--- a/pkgs/tools/misc/hddtemp/default.nix
+++ b/pkgs/tools/misc/hddtemp/default.nix
@@ -19,11 +19,11 @@ stdenv.mkDerivation rec {
   patches = [ ./byteswap.patch ./dontwake.patch ./execinfo.patch ./satacmds.patch ];
 
   configureFlags = [
-    "--with-db-path=${placeholder "out"}/share/${pname}/hddtemp.db"
+    "--with-db-path=${placeholder "out"}/share/hddtemp/hddtemp.db"
   ];
 
   postInstall = ''
-    install -Dm444 ${db} $out/share/${pname}/hddtemp.db
+    install -Dm444 ${db} $out/share/hddtemp/hddtemp.db
   '';
 
   enableParallelBuilding = true;
