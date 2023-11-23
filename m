From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sgdboop: init at 1.2.8
Date: Thu, 23 Nov 2023 05:00:10 +0000
Message-ID: <269369.patch.e0edb4a8be57@nixpkgs.nixlore.dev>
In-Reply-To: <269369@nixpkgs.nixlore.dev>
References: <269369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269369/commits/e0edb4a8be57283ba03d8fe6dee033ddac0baa59
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/sgdboop/default.nix | 46 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/tools/games/sgdboop/default.nix

diff --git a/pkgs/tools/games/sgdboop/default.nix b/pkgs/tools/games/sgdboop/default.nix
new file mode 100644
index 000000000000..2c5d69731947
--- /dev/null
+++ b/pkgs/tools/games/sgdboop/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, curl
+, iup
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sgdboop";
+  version = "1.2.8";
+
+  src = fetchFromGitHub {
+    owner = "SteamGridDB";
+    repo = "SGDBoop";
+    rev = "v${version}";
+    hash = "sha256-bdSzTwObMEBe1pHTDwXeJ3GXmOwwFp4my7qTmifX218=";
+  };
+
+  makeFlags = [
+    # Makefile copies a bundled libiup.so, so put it somewhere it won't be found
+    "USER_LIB_PATH=ignored"
+
+    # The Flakepak install just copies things to /app - otherwise wants to do things with XDG
+    "FLATPAK_ID=fake"
+  ];
+
+  postPatch = ''
+    sed -i "s|Exec=|Exec=$out/bin/|" linux-release/com.steamgriddb.SGDBoop.desktop
+    sed -i "s|/app/|$out/|g" Makefile
+  '';
+
+  postInstall = ''
+    rm -r "$out/share/metainfo"
+  '';
+
+  buildInputs = [ curl iup ];
+
+  meta = {
+    description = "A program used for applying custom artwork to Steam, using SteamGridDB";
+    homepage = "https://github.com/SteamGridDB/SGDBoop/";
+    license = lib.licenses.cc-by-nc-sa-40;
+    maintainers = [ lib.maintainers.puffnfresh ];
+    mainProgram = "SGDBoop";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 849d917372ab..bfe6a7cca82d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38439,6 +38439,8 @@ with pkgs;
 
   steam-rom-manager = callPackage ../tools/games/steam-rom-manager { };
 
+  sgdboop = callPackage ../tools/games/sgdboop { };
+
   sdlpop = callPackage ../games/sdlpop { };
 
   stepmania = callPackage ../games/stepmania { };
