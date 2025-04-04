From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octodns-providers.transip: init at 0.0.4
Date: Fri, 04 Apr 2025 14:20:37 +0000
Message-ID: <396048.patch.d6cbe3f82e90@nixpkgs.nixlore.dev>
In-Reply-To: <396048@nixpkgs.nixlore.dev>
References: <396048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396048/commits/d6cbe3f82e90940b037d9064f9a11b1745b2c29f
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octodns/providers/transip/default.nix     | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/tools/networking/octodns/providers/transip/default.nix

diff --git a/pkgs/tools/networking/octodns/providers/transip/default.nix b/pkgs/tools/networking/octodns/providers/transip/default.nix
new file mode 100644
index 000000000000..70557d0ae799
--- /dev/null
+++ b/pkgs/tools/networking/octodns/providers/transip/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  octodns,
+  pytestCheckHook,
+  setuptools,
+  python-transip,
+}:
+buildPythonPackage rec {
+  pname = "octodns-transip";
+  version = "0.0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "octodns";
+    repo = "octodns-transip";
+    tag = "v${version}";
+    hash = "sha256-Mq5UwhU7hPK3RgD3TWz6l8Qjtv7VN5TP+3b4ESN2jGs=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    octodns
+    python-transip
+  ];
+
+  env.OCTODNS_RELEASE = 1;
+
+  pythonImportsCheck = [
+    "octodns_transip"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "octoDNS provider that targets Transip DNS";
+    homepage = "https://github.com/octodns/octodns-transip";
+    changelog = "https://github.com/octodns/octodns-transip/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.provokateurin ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c61658d858f..5c4d97a0af9a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -428,6 +428,7 @@ with pkgs;
     powerdns = python3Packages.callPackage ../tools/networking/octodns/providers/powerdns { };
     cloudflare = python3Packages.callPackage ../tools/networking/octodns/providers/cloudflare { };
     ddns = python3Packages.callPackage ../tools/networking/octodns/providers/ddns { };
+    transip = python3Packages.callPackage ../tools/networking/octodns/providers/transip { };
   };
 
   oletools = with python3.pkgs; toPythonApplication oletools;
