From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.cadwyn: init at 5.4.4
Date: Wed, 26 Mar 2025 09:42:30 +0000
Message-ID: <393351.patch.aafb6e2c8d3a@nixpkgs.nixlore.dev>
In-Reply-To: <393351@nixpkgs.nixlore.dev>
References: <393351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393351/commits/aafb6e2c8d3acabb174e8a1a224558145ce09725
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/cadwyn/default.nix         | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/cadwyn/default.nix

diff --git a/pkgs/development/python-modules/cadwyn/default.nix b/pkgs/development/python-modules/cadwyn/default.nix
new file mode 100644
index 000000000000..b483cc3675b9
--- /dev/null
+++ b/pkgs/development/python-modules/cadwyn/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+  # runtime dependencies
+  fastapi,
+  issubclass,
+  jinja2,
+  pydantic,
+  starlette,
+  typing-extensions,
+  typing-inspection,
+  # test dependencies
+  dirty-equals,
+  httpx,
+  inline-snapshot,
+  pydantic-settings,
+  pytest-fixture-classes,
+  python-multipart,
+  svcs,
+  typer,
+  uvicorn,
+}:
+
+buildPythonPackage rec {
+  pname = "cadwyn";
+  version = "5.4.4";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "zmievsa";
+    repo = "cadwyn";
+    tag = version;
+    hash = "sha256-u5TNk0sATdTIEvM0Ri5U+o7/3gCG5Y+BTp3GGuBQAvE=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    fastapi
+    issubclass
+    jinja2
+    pydantic
+    starlette
+    typing-extensions
+    typing-inspection
+  ];
+
+  pythonImportsCheck = [ "cadwyn" ];
+
+  nativeCheckInputs = [
+    dirty-equals
+    httpx
+    inline-snapshot
+    pydantic-settings
+    pytestCheckHook
+    pytest-fixture-classes
+    python-multipart
+    svcs
+    typer
+    uvicorn
+  ];
+
+  meta = {
+    description = "Production-ready community-driven modern Stripe-like API versioning in FastAPI";
+    homepage = "https://github.com/zmievsa/cadwyn";
+    changelog = "https://github.com/zmievsa/cadwyn/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ taranarmo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3f4e670d629a..fe204cb36216 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2230,6 +2230,8 @@ self: super: with self; {
 
   cachy = callPackage ../development/python-modules/cachy { };
 
+  cadwyn = callPackage ../development/python-modules/cadwyn { };
+
   caffe = toPythonModule (
     pkgs.caffe.override {
       pythonSupport = true;
