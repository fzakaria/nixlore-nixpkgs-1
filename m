From: "Rutger" <rutgerdj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pgsql-tools: remove darwin builds I've removed the darwin builds since they were failing. I don't have any MacOS hardware so I can't really test it. I was hoping that just downloading the right release would allow the darwin build to succeed.
Date: Tue, 01 Jul 2025 06:42:00 +0000
Message-ID: <421399.patch.e029bfe26490@nixpkgs.nixlore.dev>
In-Reply-To: <421399@nixpkgs.nixlore.dev>
References: <421399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421399/commits/e029bfe2649045815a3021342d7a046f7da9b213
X-GitHub-Login: Rutgerdj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgsql-tools/fetch_hashes.sh |  2 --
 pkgs/by-name/pg/pgsql-tools/package.nix     | 10 ++++------
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pg/pgsql-tools/fetch_hashes.sh b/pkgs/by-name/pg/pgsql-tools/fetch_hashes.sh
index 17aff7e319e9..e70c7318d8c4 100755
--- a/pkgs/by-name/pg/pgsql-tools/fetch_hashes.sh
+++ b/pkgs/by-name/pg/pgsql-tools/fetch_hashes.sh
@@ -8,8 +8,6 @@ BASE_URL="https://github.com/microsoft/pgsql-tools/releases/download/v${VERSION}
 declare -A ARCHES=(
   ["x86_64-linux"]="linux-x64"
   ["aarch64-linux"]="linux-arm64"
-  ["x86_64-darwin"]="osx-x86"
-  ["aarch64-darwin"]="osx-arm64"
 )
 
 declare -A HASHES
diff --git a/pkgs/by-name/pg/pgsql-tools/package.nix b/pkgs/by-name/pg/pgsql-tools/package.nix
index d117db4d0545..de2fdca20bd3 100644
--- a/pkgs/by-name/pg/pgsql-tools/package.nix
+++ b/pkgs/by-name/pg/pgsql-tools/package.nix
@@ -11,12 +11,12 @@ stdenv.mkDerivation rec {
 
   src =
     let
-      selectSystem = attrs: attrs.${stdenv.hostPlatform.system};
+      selectSystem =
+        attrs:
+        attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
       arch = selectSystem {
         x86_64-linux = "linux-x64";
         aarch64-linux = "linux-arm64";
-        x86_64-darwin = "osx-x86";
-        aarch64-darwin = "osx-arm64";
       };
     in
     fetchurl {
@@ -26,8 +26,6 @@ stdenv.mkDerivation rec {
       sha256 = selectSystem {
         aarch64-linux = "1vai84yqk34rkbddczvfr3m1g8d7hhcdigm4rk6zff4zhq133k4r";
         x86_64-linux = "101504x7lc98kfmzfp7mna48qcsf5df77f5y28asgnwysb1jjvq1";
-        x86_64-darwin = "1340ni7c7gd7vix3s7pwv6spggvj603alqi3zsm5r97qb32qk41i";
-        aarch64-darwin = "1c6pnbxvgn84i724c4812rfqsnk0skmn0v395mmbz5w8qlixll8s";
       };
     };
 
@@ -44,7 +42,7 @@ stdenv.mkDerivation rec {
     description = "PostgreSQL tools service is a backend service for PostgreSQL server tools, offering features such as connection management, query execution with result set handling, and language service support via the VS Code protocol.";
     changelog = "https://github.com/microsoft/pgsql-tools/releases";
     license = with licenses; [ mit ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = lib.platforms.linux;
     maintainers = with maintainers; [ rutgerdj ];
     mainProgram = "ossdbtoolsservice_main";
   };
