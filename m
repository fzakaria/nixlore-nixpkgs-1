From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] geo-activity-playground: init at 0.38.2
Date: Thu, 28 Dec 2023 19:09:31 +0000
Message-ID: <277386.patch.5b66b8ac9026@nixpkgs.nixlore.dev>
In-Reply-To: <277386@nixpkgs.nixlore.dev>
References: <277386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277386/commits/5b66b8ac90264745c6f52671e391f9c7cf58e80f
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ge/geo-activity-playground/package.nix    | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ge/geo-activity-playground/package.nix

diff --git a/pkgs/by-name/ge/geo-activity-playground/package.nix b/pkgs/by-name/ge/geo-activity-playground/package.nix
new file mode 100644
index 000000000000..426ade0ab39e
--- /dev/null
+++ b/pkgs/by-name/ge/geo-activity-playground/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+python3.pkgs.buildPythonApplication rec {
+  pname = "geo-activity-playground";
+  version = "0.38.2";
+  src = fetchFromGitHub {
+    repo = "geo-activity-playground";
+    owner = "martin-ueding";
+    tag = version;
+    hash = "sha256-L4o4z659u0xrOmck/FLhZ694G7UdPzLDofjMumDGNog=";
+  };
+  pyproject = true;
+
+  nativeBuildInputs = [ python3.pkgs.pythonRelaxDepsHook ];
+  build-system = [ python3.pkgs.poetry-core ];
+  dependencies = with python3.pkgs; [
+    shapely
+    coloredlogs
+    geojson
+    matplotlib
+    pandas
+    scipy
+    tqdm
+    requests
+    fitdecode
+    gpxpy
+    stravalib
+    flask
+    altair
+    tcxreader
+    pyarrow
+    vegafusion
+    vl-convert-python
+    xmltodict
+    appdirs
+    imagehash
+  ];
+  pythonRelaxDeps = [
+    "matplotlib"
+    "xmltodict"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Data analysis and visualization based on GPS tracked outdoor activities";
+    homepage = "https://martin-ueding.github.io/geo-activity-playground/";
+    changelog = "https://martin-ueding.github.io/geo-activity-playground/reference/changelog/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ antonmosich ];
+    mainProgram = "geo-activity-playground";
+  };
+}
