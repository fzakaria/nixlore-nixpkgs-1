From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stac-validator: init at 3.4.0
Date: Wed, 16 Oct 2024 21:09:24 +0000
Message-ID: <349140.patch.dd98f9d88f83@nixpkgs.nixlore.dev>
In-Reply-To: <349140@nixpkgs.nixlore.dev>
References: <349140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349140/commits/dd98f9d88f83f4d049db95e295150f8eb72a9599
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivan Mincik <ivan.mincik@gmail.com>
---
 pkgs/by-name/st/stac-validator/package.nix | 36 ++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/st/stac-validator/package.nix

diff --git a/pkgs/by-name/st/stac-validator/package.nix b/pkgs/by-name/st/stac-validator/package.nix
new file mode 100644
index 000000000000..5cba3cb49d0c
--- /dev/null
+++ b/pkgs/by-name/st/stac-validator/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "stac-validator";
+  version = "3.4.0";
+  pyproject = true;
+  disabled = python3Packages.pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "stac-utils";
+    repo = "stac-validator";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-e3v8WvVbZcxN91w+YNUmSILZ1nZ9Vy1UbEpCQkTMQpQ=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    click
+    jsonschema
+    requests
+  ];
+
+  pythonImportsCheck = [ "stac_validator" ];
+
+  meta = {
+    description = "Validator for the SpatioTemporal Asset Catalog (STAC) specification";
+    homepage = "https://github.com/stac-utils/stac-validator";
+    license = lib.licenses.asl20;
+    maintainers = lib.teams.geospatial.members;
+  };
+}
