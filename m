From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite-jdbc: 3.25.2 -> 3.49.1.0
Date: Sat, 01 Mar 2025 15:30:45 +0000
Message-ID: <386121.patch.2b94af0ac3f4@nixpkgs.nixlore.dev>
In-Reply-To: <386121@nixpkgs.nixlore.dev>
References: <386121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386121/commits/2b94af0ac3f4fc224d91629adccd51a2e5fb5403
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlite-jdbc/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sq/sqlite-jdbc/package.nix b/pkgs/by-name/sq/sqlite-jdbc/package.nix
index d7595c6d790e..1204a882da5f 100644
--- a/pkgs/by-name/sq/sqlite-jdbc/package.nix
+++ b/pkgs/by-name/sq/sqlite-jdbc/package.nix
@@ -6,25 +6,25 @@
 
 stdenv.mkDerivation rec {
   pname = "sqlite-jdbc";
-  version = "3.25.2";
+  version = "3.49.1.0";
 
   src = fetchMavenArtifact {
     groupId = "org.xerial";
     artifactId = "sqlite-jdbc";
     inherit version;
-    sha256 = "1xk5fi2wzq3jspvbdm5hvs78501i14jy3v7x6fjnh5fnpqdacpd4";
+    hash = "sha256-XIYJ0so0HeuMb3F3iXS1ukmVx9MtfHyJ2TkqPnLDkpE=";
   };
 
   installPhase = ''
     install -m444 -D ${src}/share/java/*${pname}-${version}.jar "$out/share/java/${pname}-${version}.jar"
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/xerial/sqlite-jdbc";
     description = "Library for accessing and creating SQLite database files in Java";
-    license = licenses.asl20;
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ jraygauthier ];
+    license = lib.licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ jraygauthier ];
   };
 }
