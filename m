From: "Elian Doran" <contact@eliandoran.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] map-machine: init at 0.1.9
Date: Sat, 20 Apr 2024 18:38:30 +0000
Message-ID: <305602.patch.039257fac0c0@nixpkgs.nixlore.dev>
In-Reply-To: <305602@nixpkgs.nixlore.dev>
References: <305602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305602/commits/039257fac0c06602a6fbaa689abb2ba92f7cdb69
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-a-keyword-arg-for-urllib3-v1-and-v2.patch | 26 +++++++++++
 pkgs/by-name/ma/map-machine/package.nix       | 46 +++++++++++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/ma/map-machine/0001-fix-Makes-fields-a-keyword-arg-for-urllib3-v1-and-v2.patch
 create mode 100644 pkgs/by-name/ma/map-machine/package.nix

diff --git a/pkgs/by-name/ma/map-machine/0001-fix-Makes-fields-a-keyword-arg-for-urllib3-v1-and-v2.patch b/pkgs/by-name/ma/map-machine/0001-fix-Makes-fields-a-keyword-arg-for-urllib3-v1-and-v2.patch
new file mode 100644
index 000000000000..615c0055083f
--- /dev/null
+++ b/pkgs/by-name/ma/map-machine/0001-fix-Makes-fields-a-keyword-arg-for-urllib3-v1-and-v2.patch
@@ -0,0 +1,26 @@
+From dd7462e3b3bf9f8a7dc7fdb839906a15defc05e9 Mon Sep 17 00:00:00 2001
+From: Clement Skau <clementskau+github@gmail.com>
+Date: Fri, 6 Oct 2023 16:50:26 +0200
+Subject: [PATCH] fix: Makes fields a keyword arg for urllib3 v1 and v2
+ compatibility.
+
+---
+ map_machine/osm/osm_getter.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/map_machine/osm/osm_getter.py b/map_machine/osm/osm_getter.py
+index 86e5192..4dcc6b5 100644
+--- a/map_machine/osm/osm_getter.py
++++ b/map_machine/osm/osm_getter.py
+@@ -71,7 +71,7 @@ def get_data(address: str, parameters: dict[str, str]) -> bytes:
+     urllib3.disable_warnings()
+ 
+     try:
+-        result = pool_manager.request("GET", address, parameters)
++        result = pool_manager.request("GET", address, fields=parameters)
+     except urllib3.exceptions.MaxRetryError:
+         raise NetworkError("Cannot download data: too many attempts.")
+ 
+-- 
+2.42.0
+
diff --git a/pkgs/by-name/ma/map-machine/package.nix b/pkgs/by-name/ma/map-machine/package.nix
new file mode 100644
index 000000000000..d978abfd0098
--- /dev/null
+++ b/pkgs/by-name/ma/map-machine/package.nix
@@ -0,0 +1,46 @@
+{ lib, python3Packages, fetchFromGitHub }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "map-machine";
+  version = "0.1.9";
+
+  src = fetchFromGitHub {
+    owner = "enzet";
+    repo = "map-machine";
+    rev = "v${version}";
+    hash = "sha256-aOfvVyTgDxh7T2oAc+S1eU9b/JjXAhfc3WfR27ECXcY=";
+  };
+
+  patches = [
+    # see https://github.com/enzet/map-machine/issues/152 and https://github.com/enzet/map-machine/pull/157
+    ./0001-fix-Makes-fields-a-keyword-arg-for-urllib3-v1-and-v2.patch
+  ];
+
+  checkInputs = [
+    python3Packages.pytest
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    urllib3
+    svgwrite
+    shapely
+    pyyaml
+    pycairo
+    portolan
+    pillow
+    colour
+    cairosvg
+    moire
+  ];
+
+  meta = with lib; {
+    description = "Python renderer for OpenStreetMap with custom icons intended to display as many map features as possible";
+    homepage = "https://github.com/enzet/map-machine";
+    changelog = "https://github.com/enzet/map-machine/blob/main/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ eliandoran ];
+    platforms = platforms.unix;
+    sourceProvenance = with sourceTypes; [ fromSource ];
+    mainProgram = "map-machine";
+  };
+}
