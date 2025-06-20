From: "Mostafa Khaled" <m.khaled.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.djoser: init at 2.3.1
Date: Fri, 20 Jun 2025 17:57:41 +0000
Message-ID: <418489.patch.3accd8f7ecd7@nixpkgs.nixlore.dev>
In-Reply-To: <418489@nixpkgs.nixlore.dev>
References: <418489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418489/commits/3accd8f7ecd71b81647fdf5eb7fe580997c0ecaf
X-GitHub-Login: m04f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/djoser/default.nix         | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/djoser/default.nix

diff --git a/pkgs/development/python-modules/djoser/default.nix b/pkgs/development/python-modules/djoser/default.nix
new file mode 100644
index 000000000000..f0f9669cc046
--- /dev/null
+++ b/pkgs/development/python-modules/djoser/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  django,
+  djangorestframework-simplejwt,
+  social-auth-app-django,
+}:
+
+buildPythonPackage rec {
+  pname = "djoser";
+  version = "2.3.1";
+
+  src = fetchFromGitHub {
+    owner = "sunscrapers";
+    repo = "djoser";
+    tag = version;
+    hash = "sha256-xPhf7FiJSq5bHfAU5RKbobgnsRh/6cLcXP6vfrLdzJA=";
+  };
+
+  buildInputs = [
+    django
+    djangorestframework-simplejwt
+    social-auth-app-django
+  ];
+
+  pyproject = true;
+
+  build-system = [
+    poetry-core
+  ];
+
+  # djet isn't packaged yet
+  # nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "djoser" ];
+
+  meta = {
+    changelog = "https://github.com/sunscrapers/djoser/releases/tag/${version}";
+    description = "REST implementation of Django authentication system";
+    homepage = "https://github.com/sunscrapers/djoser";
+    maintainers = with lib.maintainers; [ MostafaKhaled ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 95f3fe42791a..ed6efd838906 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4078,6 +4078,8 @@ self: super: with self; {
 
   djmail = callPackage ../development/python-modules/djmail { };
 
+  djoser = callPackage ../development/python-modules/djoser { };
+
   dkimpy = callPackage ../development/python-modules/dkimpy { };
 
   dlib = callPackage ../development/python-modules/dlib { inherit (pkgs) dlib; };
