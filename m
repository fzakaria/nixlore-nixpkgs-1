From: "Malte Voos" <git@mal.tc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] whoogle-search: init at 0.9.0
Date: Wed, 23 Oct 2024 15:09:17 +0000
Message-ID: <350730.patch.838a9fd7f87b@nixpkgs.nixlore.dev>
In-Reply-To: <350730@nixpkgs.nixlore.dev>
References: <350730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350730/commits/838a9fd7f87b3400733f22716408271e46c940f2
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whoogle-search/package.nix | 77 ++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/wh/whoogle-search/package.nix

diff --git a/pkgs/by-name/wh/whoogle-search/package.nix b/pkgs/by-name/wh/whoogle-search/package.nix
new file mode 100644
index 000000000000..d08df26f7657
--- /dev/null
+++ b/pkgs/by-name/wh/whoogle-search/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  nixosTests,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "whoogle-search";
+  version = "0.9.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "whoogle_search";
+    inherit version;
+    hash = "sha256-JpTvt7A81gisijWaXu0Rh/vPwjA95hvmpzRBwjvByiI=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    attrs
+    beautifulsoup4
+    brotli
+    cachelib
+    certifi
+    cffi
+    chardet
+    click
+    cryptography
+    cssutils
+    defusedxml
+    flask
+    idna
+    itsdangerous
+    jinja2
+    markupsafe
+    more-itertools
+    packaging
+    pluggy
+    pycodestyle
+    pycparser
+    pyopenssl
+    pyparsing
+    pysocks
+    python-dateutil
+    requests
+    soupsieve
+    stem
+    urllib3
+    validators
+    waitress
+    wcwidth
+    werkzeug
+    python-dotenv
+  ];
+
+  postInstall = ''
+    # This creates renamed versions of the static files for cache busting,
+    # without which whoogle will not run. If we don't do this here, whoogle
+    # will attempt to create them on startup, which fails since the nix store
+    # is read-only.
+    python3 $out/${python3Packages.python.sitePackages}/app/__init__.py
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) whoogle-search;
+  };
+
+  meta = {
+    homepage = "https://github.com/benbusby/whoogle-search";
+    description = "A self-hosted, ad-free, privacy-respecting metasearch engine";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ malte-v ];
+    mainProgram = "whoogle-search";
+  };
+}
