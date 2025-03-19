From: "Daniel Kempkens" <daniel+git@kempkens.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octodns-ovh: init at 0.0.2
Date: Wed, 19 Mar 2025 22:58:23 +0000
Message-ID: <391397.patch.4673fef1ea55@nixpkgs.nixlore.dev>
In-Reply-To: <391397@nixpkgs.nixlore.dev>
References: <391397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391397/commits/4673fef1ea55d8b27df1da95fc1712dd6bcd0539
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octodns/providers/ovh/default.nix         | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/tools/networking/octodns/providers/ovh/default.nix

diff --git a/pkgs/tools/networking/octodns/providers/ovh/default.nix b/pkgs/tools/networking/octodns/providers/ovh/default.nix
new file mode 100644
index 000000000000..2d3f99bd5eb9
--- /dev/null
+++ b/pkgs/tools/networking/octodns/providers/ovh/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  octodns,
+  ovh,
+  pytestCheckHook,
+  pythonOlder,
+  requests,
+  requests-mock,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "octodns-ovh";
+  version = "0.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "octodns";
+    repo = "octodns-ovh";
+    tag = "v${version}";
+    hash = "sha256-/OiQQ+RkkL17E7R3Xz55R58SVJQPisURNhxgmpTvgu0=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    octodns
+    ovh
+    requests
+  ];
+
+  pythonImportsCheck = [ "octodns_ovh" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  disabledTests = [ "test_apply" ];
+
+  meta = {
+    description = "OVHcloud DNS v6 API provider for octoDNS";
+    homepage = "https://github.com/octodns/octodns-ovh/";
+    changelog = "https://github.com/octodns/octodns-ovh/blob/${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nifoc ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4495b4d2e976..c5f71b0e27e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -372,6 +372,7 @@ with pkgs;
     bind = python3Packages.callPackage ../tools/networking/octodns/providers/bind { };
     gandi = python3Packages.callPackage ../tools/networking/octodns/providers/gandi { };
     hetzner = python3Packages.callPackage ../tools/networking/octodns/providers/hetzner { };
+    ovh = python3Packages.callPackage ../tools/networking/octodns/providers/ovh { };
     powerdns = python3Packages.callPackage ../tools/networking/octodns/providers/powerdns { };
     cloudflare = python3Packages.callPackage ../tools/networking/octodns/providers/cloudflare { };
   };
