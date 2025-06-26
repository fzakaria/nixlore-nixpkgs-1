From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nominatim-ui: init at 3.7.1
Date: Thu, 26 Jun 2025 07:52:32 +0000
Message-ID: <420151.patch.a4f9acfc071f@nixpkgs.nixlore.dev>
In-Reply-To: <420151@nixpkgs.nixlore.dev>
References: <420151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420151/commits/a4f9acfc071ff4f090bb8afa192d9f0aaffa8958
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Valentin Gagarin <valentin@gagarin.work>
Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/no/nominatim-ui/package.nix | 36 ++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/no/nominatim-ui/package.nix

diff --git a/pkgs/by-name/no/nominatim-ui/package.nix b/pkgs/by-name/no/nominatim-ui/package.nix
new file mode 100644
index 000000000000..f4b09e84694b
--- /dev/null
+++ b/pkgs/by-name/no/nominatim-ui/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nominatim-ui";
+  version = "3.7.1";
+
+  src = fetchFromGitHub {
+    owner = "osm-search";
+    repo = "nominatim-ui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TliTWDKdIp7Z0uYw5P65i06NQAUNwNymUsSYrihVZFE=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    cp --archive dist $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Debugging user interface for Nominatim geocoder";
+    homepage = "https://github.com/osm-search/nominatim-ui";
+    license = lib.licenses.gpl2;
+    teams = with lib.teams; [
+      geospatial
+      ngi
+    ];
+    changelog = "https://github.com/osm-search/nominatim-ui/releases/tag/v${finalAttrs.version}";
+  };
+})
