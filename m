From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tt-rss-plugin-data-migration: init at unstable-2023-11-01
Date: Fri, 03 Jan 2025 06:46:52 +0000
Message-ID: <370519.patch.38b33b8f42a6@nixpkgs.nixlore.dev>
In-Reply-To: <370519@nixpkgs.nixlore.dev>
References: <370519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370519/commits/38b33b8f42a6508cc6d55b1d45666ce7b75bee29
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tt-rss-plugin-data-migration/package.nix  | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/tt/tt-rss-plugin-data-migration/package.nix

diff --git a/pkgs/by-name/tt/tt-rss-plugin-data-migration/package.nix b/pkgs/by-name/tt/tt-rss-plugin-data-migration/package.nix
new file mode 100644
index 000000000000..c5c484eda3e9
--- /dev/null
+++ b/pkgs/by-name/tt/tt-rss-plugin-data-migration/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+}:
+
+stdenv.mkDerivation {
+  pname = "tt-rss-plugin-data-migration";
+  version = "0-unstable-2023-11-01";
+
+  src = fetchgit {
+    url = "https://git.tt-rss.org/fox/ttrss-data-migration.git";
+    rev = "e13d5f97b4887ce7b57b3d76228d838dec15963d";
+    hash = "sha256-xnbR5IQ0h7ilxchNj55ROZdq1L7MIAwv3/00k09WTTs=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D init.php $out/data_migration/init.php
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Plugin for TT-RSS to exports and imports *all* articles of a specific user via neutral format (JSON files in a ZIP archive)";
+    # this plugin doesn't have a license file
+    license = lib.licenses.unfree;
+    homepage = "https://git.tt-rss.org/fox/ttrss-data-migration.git/";
+    maintainers = with lib.maintainers; [ wrvsrx ];
+    platforms = lib.platforms.all;
+  };
+}
