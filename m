From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.qbittorrent-api: 2024.11.70 -> 2024.12.71
Date: Thu, 26 Dec 2024 04:55:59 +0000
Message-ID: <368252.patch.3a388af82578@nixpkgs.nixlore.dev>
In-Reply-To: <368252@nixpkgs.nixlore.dev>
References: <368252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368252/commits/3a388af82578435491a40db98c2ee6dc1d5afbfe
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qbittorrent-api/default.nix               | 34 +++++++++++--------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/qbittorrent-api/default.nix b/pkgs/development/python-modules/qbittorrent-api/default.nix
index 81a06893badc..6d38c3a86c54 100644
--- a/pkgs/development/python-modules/qbittorrent-api/default.nix
+++ b/pkgs/development/python-modules/qbittorrent-api/default.nix
@@ -2,45 +2,49 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  requests,
-  urllib3,
-  packaging,
+
+  # build-system
   setuptools,
   setuptools-scm,
+
+  # dependencies
+  packaging,
+  requests,
+  urllib3,
 }:
 
 buildPythonPackage rec {
   pname = "qbittorrent-api";
-  version = "2024.11.70";
+  version = "2024.12.71";
   pyproject = true;
 
   src = fetchPypi {
     pname = "qbittorrent_api";
     inherit version;
-    hash = "sha256-4UqOrWhZHyu39pF7aLvZUOFjFgTSpbSlXFLrPPOWrzA=";
+    hash = "sha256-S7YqwHWCbUdSneViiWvZf+hSfS9VhRrDYR17IhxFB+I=";
   };
 
-  propagatedBuildInputs = [
-    requests
-    urllib3
-    packaging
-  ];
-
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
+  dependencies = [
+    packaging
+    requests
+    urllib3
+  ];
+
   # Tests require internet access
   doCheck = false;
 
   pythonImportsCheck = [ "qbittorrentapi" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python client implementation for qBittorrent's Web API";
     homepage = "https://github.com/rmartin16/qbittorrent-api";
     changelog = "https://github.com/rmartin16/qbittorrent-api/blob/v${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ savyajha ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ savyajha ];
   };
 }
