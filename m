From: "Lucas Denefle" <lucas.denefle@converge.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.kicost-digikey-api-v3: init at 0.1.3
Date: Fri, 05 Apr 2024 09:33:12 +0000
Message-ID: <301782.patch.668a2c3a9d6d@nixpkgs.nixlore.dev>
In-Reply-To: <301782@nixpkgs.nixlore.dev>
References: <301782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301782/commits/668a2c3a9d6d2ceb9683206ea5da99b25c96ac6a
X-GitHub-Login: ldenefle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kicost-digikey-api-v3/default.nix         | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/kicost-digikey-api-v3/default.nix

diff --git a/pkgs/development/python-modules/kicost-digikey-api-v3/default.nix b/pkgs/development/python-modules/kicost-digikey-api-v3/default.nix
new file mode 100644
index 000000000000..6fb5599a594f
--- /dev/null
+++ b/pkgs/development/python-modules/kicost-digikey-api-v3/default.nix
@@ -0,0 +1,34 @@
+{ lib, buildPythonPackage, fetchFromGitHub, python3Packages }:
+
+buildPythonPackage rec {
+  pname = "kicost-digikey-api-v3";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "set-soft";
+    repo = "kicost-digikey-api-v3";
+    rev = "v${version}";
+    hash = "sha256-O4bYvf8EnAlcgJ/fqYEuo2+37Q6lTdmlSrmaD2Cl/q8=";
+  };
+
+  dependencies = with python3Packages; [
+    inflection
+    requests
+    urllib3
+    six
+    certifi
+    pyopenssl
+    tldextract
+    python-dateutil
+  ];
+
+  doCheck = false;
+  pythonImportsCheck = [ "kicost_digikey_api_v3" ];
+
+  meta = with lib; {
+    description = "KiCost plugin for the Digikey PartSearch API";
+    homepage = "https://github.com/set-soft/kicost-digikey-api-v3";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ sephalon ldenefle ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 47752b01aee9..6ae7b12ab93e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6322,6 +6322,8 @@ self: super: with self; {
     python3 = python;
   }).src;
 
+  kicost-digikey-api-v3 = callPackage ../development/python-modules/kicost-digikey-api-v3 { };
+
   kinparse = callPackage ../development/python-modules/kinparse { };
 
   kiss-headers = callPackage ../development/python-modules/kiss-headers { };
