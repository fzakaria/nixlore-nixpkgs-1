From: "Preston Pan" <ret2pop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] octodns-cloudflare: init at 0.0.9
Date: Tue, 18 Feb 2025 07:36:04 +0000
Message-ID: <383034.patch.3a24073022af@nixpkgs.nixlore.dev>
In-Reply-To: <383034@nixpkgs.nixlore.dev>
References: <383034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383034/commits/3a24073022affe5999c55efaf591e0267d6b5e28
X-GitHub-Login: ret2pop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octodns/providers/cloudflare/default.nix  | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/tools/networking/octodns/providers/cloudflare/default.nix

diff --git a/pkgs/tools/networking/octodns/providers/cloudflare/default.nix b/pkgs/tools/networking/octodns/providers/cloudflare/default.nix
new file mode 100644
index 000000000000..d2311ac859ba
--- /dev/null
+++ b/pkgs/tools/networking/octodns/providers/cloudflare/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  octodns,
+  pytestCheckHook,
+  pythonOlder,
+  requests,
+  requests-mock,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "octodns-cloudflare";
+  version = "0.0.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "octodns";
+    repo = "octodns-cloudflare";
+    tag = "v${version}";
+    hash = "sha256-VHmi/ClCZCruz0wSSZC81nhN7i31vK29TsYzyrRJNTY=";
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
+  pythonImportsCheck = [ "octodns_cloudflare" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  meta = {
+    description = "Cloudflare API provider for octoDNS";
+    homepage = "https://github.com/octodns/octodns-cloudflare/";
+    changelog = "https://github.com/octodns/octodns-cloudflare/blob/${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d19bd26af879..4b7d6366a4c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -369,6 +369,7 @@ with pkgs;
     gandi = python3Packages.callPackage ../tools/networking/octodns/providers/gandi { };
     hetzner = python3Packages.callPackage ../tools/networking/octodns/providers/hetzner { };
     powerdns = python3Packages.callPackage ../tools/networking/octodns/providers/powerdns { };
+    cloudflare = python3Packages.callPackage ../tools/networking/octodns/providers/cloudflare { };
   };
 
   oletools = with python3.pkgs; toPythonApplication oletools;
