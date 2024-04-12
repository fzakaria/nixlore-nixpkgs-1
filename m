From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.python-digitalocean: rename from digital-ocean
Date: Fri, 12 Apr 2024 19:22:36 +0000
Message-ID: <303686.patch.82dfc5fa5fa7@nixpkgs.nixlore.dev>
In-Reply-To: <303686@nixpkgs.nixlore.dev>
References: <303686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303686/commits/82dfc5fa5fa72b3e620bb7eb307c6e557cd1fac6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/digitalocean/default.nix   | 58 -------------------
 .../python-digitalocean/default.nix           | 58 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 61 insertions(+), 60 deletions(-)
 delete mode 100644 pkgs/development/python-modules/digitalocean/default.nix
 create mode 100644 pkgs/development/python-modules/python-digitalocean/default.nix

diff --git a/pkgs/development/python-modules/digitalocean/default.nix b/pkgs/development/python-modules/digitalocean/default.nix
deleted file mode 100644
index c0ab09542d95..000000000000
--- a/pkgs/development/python-modules/digitalocean/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  jsonpickle,
-  pytestCheckHook,
-  pythonOlder,
-  requests,
-  responses,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "python-digitalocean";
-  version = "1.17.0";
-  pyproject = true;
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "koalalorenzo";
-    repo = "python-digitalocean";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-CIYW6vl+IOO94VyfgTjJ3T13uGtz4BdKyVmE44maoLA=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    jsonpickle
-    requests
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    responses
-  ];
-
-  preCheck = ''
-    cd digitalocean
-  '';
-
-  # Test tries to access the network
-  disabledTests = [ "TestFirewall" ];
-
-  pythonImportsCheck = [ "digitalocean" ];
-
-  meta = with lib; {
-    description = "Python API to manage Digital Ocean Droplets and Images";
-    homepage = "https://github.com/koalalorenzo/python-digitalocean";
-    changelog = "https://github.com/koalalorenzo/python-digitalocean/releases/tag/v${version}";
-    license = with licenses; [ lgpl3Only ];
-    maintainers = with maintainers; [
-      kiwi
-      teh
-    ];
-  };
-}
diff --git a/pkgs/development/python-modules/python-digitalocean/default.nix b/pkgs/development/python-modules/python-digitalocean/default.nix
new file mode 100644
index 000000000000..c0ab09542d95
--- /dev/null
+++ b/pkgs/development/python-modules/python-digitalocean/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  jsonpickle,
+  pytestCheckHook,
+  pythonOlder,
+  requests,
+  responses,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "python-digitalocean";
+  version = "1.17.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "koalalorenzo";
+    repo = "python-digitalocean";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-CIYW6vl+IOO94VyfgTjJ3T13uGtz4BdKyVmE44maoLA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    jsonpickle
+    requests
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    responses
+  ];
+
+  preCheck = ''
+    cd digitalocean
+  '';
+
+  # Test tries to access the network
+  disabledTests = [ "TestFirewall" ];
+
+  pythonImportsCheck = [ "digitalocean" ];
+
+  meta = with lib; {
+    description = "Python API to manage Digital Ocean Droplets and Images";
+    homepage = "https://github.com/koalalorenzo/python-digitalocean";
+    changelog = "https://github.com/koalalorenzo/python-digitalocean/releases/tag/v${version}";
+    license = with licenses; [ lgpl3Only ];
+    maintainers = with maintainers; [
+      kiwi
+      teh
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d6f6e358a7b9..4a7557681409 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -106,6 +106,7 @@ mapAliases ({
   diff_cover = diff-cover; # added 2021-07-02
   discogs_client = discogs-client; # added 2021-07-02
   distutils_extra = distutils-extra; # added 2023-10-12
+  digital-ocean = python-digitalocean; # addad 2024-04-12
   djangorestframework-jwt = drf-jwt; # added 2021-07-20
   django-sampledatahelper = throw "django-sampledatahelper was removed because it is no longer compatible to latest Django version"; # added 2022-07-18
   django_2 = throw "Django 2 has reached it's projected EOL in 2022/04 and has therefore been removed."; # added 2022-03-05
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d9a6001945e9..e1b2ce55eb8e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2971,8 +2971,6 @@ self: super: with self; {
 
   diffusers = callPackage ../development/python-modules/diffusers { };
 
-  digital-ocean = callPackage ../development/python-modules/digitalocean { };
-
   digi-xbee = callPackage ../development/python-modules/digi-xbee { };
 
   dill = callPackage ../development/python-modules/dill { };
@@ -12195,6 +12193,8 @@ self: super: with self; {
 
   python-didl-lite = callPackage ../development/python-modules/python-didl-lite { };
 
+  python-digitalocean = callPackage ../development/python-modules/python-digitalocean { };
+
   python-docx = callPackage ../development/python-modules/python-docx { };
 
   python-doi = callPackage ../development/python-modules/python-doi { };
