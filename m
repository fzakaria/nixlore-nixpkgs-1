From: "MikeHorn-git" <MikeHornProton@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mac-location-scraper: init at 1.2.0
Date: Fri, 30 May 2025 18:37:09 +0000
Message-ID: <412438.patch.714f07cc7a1b@nixpkgs.nixlore.dev>
In-Reply-To: <412438@nixpkgs.nixlore.dev>
References: <412438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412438/commits/714f07cc7a1bde78358545b7664f6ee13d635c95
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/mac-location-scraper/package.nix       | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ma/mac-location-scraper/package.nix

diff --git a/pkgs/by-name/ma/mac-location-scraper/package.nix b/pkgs/by-name/ma/mac-location-scraper/package.nix
new file mode 100644
index 000000000000..511947df49d1
--- /dev/null
+++ b/pkgs/by-name/ma/mac-location-scraper/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  python2,
+  fetchFromGitHub,
+}:
+
+python2.pkgs.buildPythonApplication {
+  pname = "Mac-Locations-Scraper";
+  version = "1.2";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "mac4n6";
+    repo = "Mac-Locations-Scraper";
+    rev = "75ae3100a8361e1afec6f01efe50e04fa590b49a";
+    hash = "sha256-QH3dxdhyaHsIUmWA4c7rglJDmeCDLfIWa7UH9yKy4BU=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $src/mac_location_scraper.py $out/bin/mac-location-scraper
+    chmod +x $out/bin/mac-location-scraper
+  '';
+
+  propagatedBuildInputs = [ python2.pkgs.simplekml ];
+
+  meta = {
+    description = "macOS/iOS database location scraper to extract location data";
+    homepage = "https://github.com/mac4n6/Mac-Locations-Scraper";
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ mikehorn ];
+    mainProgram = "mac-mocations-scraper";
+  };
+}
