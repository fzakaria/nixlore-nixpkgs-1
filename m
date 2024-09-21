From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] steamPackages.steam: convert to use finalAttrs
Date: Sat, 21 Sep 2024 22:28:15 +0000
Message-ID: <343600.patch.e6262e0cede2@nixpkgs.nixlore.dev>
In-Reply-To: <343600@nixpkgs.nixlore.dev>
References: <343600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343600/commits/e6262e0cede2220bc36e9293571372a11319ed40
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/steam.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/games/steam/steam.nix b/pkgs/games/steam/steam.nix
index 151a1ba5be46..262d682b8af8 100644
--- a/pkgs/games/steam/steam.nix
+++ b/pkgs/games/steam/steam.nix
@@ -1,22 +1,21 @@
 { lib, stdenv, fetchurl, runtimeShell, traceDeps ? false, bash }:
 
-let
-  traceLog = "/tmp/steam-trace-dependencies.log";
-  version = "1.0.0.74";
-
-in stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "steam-original";
-  inherit version;
+  version = "1.0.0.74";
 
   src = fetchurl {
     # use archive url so the tarball doesn't 404 on a new release
-    url = "https://repo.steampowered.com/steam/archive/stable/steam_${version}.tar.gz";
+    url = "https://repo.steampowered.com/steam/archive/stable/steam_${finalAttrs.version}.tar.gz";
     sha256 = "sha256-sO07g3j1Qejato2LWJ2FrW3AzfMCcBz46HEw7aKxojQ=";
   };
 
   makeFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
 
-  postInstall = ''
+  postInstall =
+  let
+   traceLog = "/tmp/steam-trace-dependencies.log";
+  in ''
     rm $out/bin/steamdeps
     ${lib.optionalString traceDeps ''
       cat > $out/bin/steamdeps <<EOF
@@ -51,4 +50,4 @@ in stdenv.mkDerivation {
     maintainers = with maintainers; [ jagajaga ];
     mainProgram = "steam";
   };
-}
+})
