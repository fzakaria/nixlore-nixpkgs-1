From: "Taha YASSINE" <yassinetaha1997@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openapi-pydantic: init at 0.5.1
Date: Thu, 13 Mar 2025 22:33:29 +0000
Message-ID: <389665.patch.a5f5355f5e26@nixpkgs.nixlore.dev>
In-Reply-To: <389665@nixpkgs.nixlore.dev>
References: <389665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389665/commits/a5f5355f5e265ed2e579af1c43ffc29b84a16b8b
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openapi-pydantic/default.nix              | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/openapi-pydantic/default.nix

diff --git a/pkgs/development/python-modules/openapi-pydantic/default.nix b/pkgs/development/python-modules/openapi-pydantic/default.nix
new file mode 100644
index 000000000000..da4053638982
--- /dev/null
+++ b/pkgs/development/python-modules/openapi-pydantic/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pydantic,
+}:
+
+buildPythonPackage rec {
+  pname = "openapi-pydantic";
+  version = "0.5.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mike-oakley";
+    repo = "openapi-pydantic";
+    rev = "v${version}";
+    hash = "sha256-SMAjzHGuu+QVWe/y8jQ4UWJI9f+pLR2BxgjvE6vOT0Q=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    pydantic
+  ];
+
+  pythonImportsCheck = [
+    "openapi_pydantic"
+  ];
+
+  meta = {
+    description = "Pydantic OpenAPI schema implementation";
+    homepage = "https://github.com/mike-oakley/openapi-pydantic";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ taha-yassine ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e5045f385ab..691b1992138a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10151,6 +10151,8 @@ self: super: with self; {
 
   openapi-core = callPackage ../development/python-modules/openapi-core { };
 
+  openapi-pydantic = callPackage ../development/python-modules/openapi-pydantic { };
+
   openapi-schema-validator = callPackage ../development/python-modules/openapi-schema-validator { };
 
   openapi-spec-validator = callPackage ../development/python-modules/openapi-spec-validator { };
