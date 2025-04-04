From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octodns-ddns: init at 0.2.1
Date: Fri, 04 Apr 2025 11:38:51 +0000
Message-ID: <396006.patch.11ebec927ba5@nixpkgs.nixlore.dev>
In-Reply-To: <396006@nixpkgs.nixlore.dev>
References: <396006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396006/commits/11ebec927ba52ee933e1766f0aa7a6fcdc2bf688
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octodns/providers/ddns/default.nix        | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/tools/networking/octodns/providers/ddns/default.nix

diff --git a/pkgs/tools/networking/octodns/providers/ddns/default.nix b/pkgs/tools/networking/octodns/providers/ddns/default.nix
new file mode 100644
index 000000000000..d03bf30653b8
--- /dev/null
+++ b/pkgs/tools/networking/octodns/providers/ddns/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  octodns,
+  pytestCheckHook,
+  setuptools,
+  requests,
+}:
+buildPythonPackage rec {
+  pname = "octodns-ddns";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "octodns";
+    repo = "octodns-ddns";
+    tag = "v${version}";
+    hash = "sha256-n4dTkJT5UmmEqtN5x2zkJe7NQtjXz3gPwwFnOmMIfIs=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    octodns
+    requests
+  ];
+
+  postPatch = ''
+    substituteInPlace tests/test_octodns_source_ddns.py \
+      --replace-fail "assertEquals" "assertEqual"
+  '';
+
+  env.OCTODNS_RELEASE = 1;
+
+  pythonImportsCheck = [
+    "octodns_ddns"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Simple Dynamic DNS source for octoDNS";
+    homepage = "https://github.com/octodns/octodns-ddns";
+    changelog = "https://github.com/octodns/octodns-ddns/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.provokateurin ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11a44028da68..887368fa1b7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -435,6 +435,7 @@ with pkgs;
     hetzner = python3Packages.callPackage ../tools/networking/octodns/providers/hetzner { };
     powerdns = python3Packages.callPackage ../tools/networking/octodns/providers/powerdns { };
     cloudflare = python3Packages.callPackage ../tools/networking/octodns/providers/cloudflare { };
+    ddns = python3Packages.callPackage ../tools/networking/octodns/providers/ddns { };
   };
 
   oletools = with python3.pkgs; toPythonApplication oletools;
