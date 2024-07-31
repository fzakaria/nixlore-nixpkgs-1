From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.fasthtml: 0.2.1
Date: Wed, 31 Jul 2024 22:30:13 +0000
Message-ID: <331387.patch.8bf11ecf2ce9@nixpkgs.nixlore.dev>
In-Reply-To: <331387@nixpkgs.nixlore.dev>
References: <331387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331387/commits/8bf11ecf2ce915ea6f9c2eebc3b9bf74252d31a3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fasthtml/default.nix       | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/fasthtml/default.nix

diff --git a/pkgs/development/python-modules/fasthtml/default.nix b/pkgs/development/python-modules/fasthtml/default.nix
new file mode 100644
index 000000000000..56f223b52182
--- /dev/null
+++ b/pkgs/development/python-modules/fasthtml/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+
+  fastcore,
+  python-dateutil,
+  starlette,
+  oauthlib,
+  itsdangerous,
+  uvicorn,
+  httpx,
+  fastlite,
+  python-multipart,
+  beautifulsoup4,
+}:
+
+buildPythonPackage rec {
+  pname = "fasthtml";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AnswerDotAI";
+    repo = "fasthtml";
+    rev = "refs/tags/${version}";
+    hash = "sha256-+4QqFdn8IRgR2EYEDv7dCHErc3Nu37M4Vdbt2n3yaV4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    fastcore
+    python-dateutil
+    starlette
+    oauthlib
+    itsdangerous
+    uvicorn
+    httpx
+    fastlite
+    python-multipart
+    beautifulsoup4
+  ];
+
+  pythonRelaxDeps = [ "fastcore" ];
+
+  pythonImportsCheck = [ "fasthtml" ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    description = "The fastest way to create an HTML app";
+    homepage = "https://fasthl.ml/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3f8f9d4b8ba7..273ecab278b9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4224,6 +4224,8 @@ self: super: with self; {
 
   faster-whisper = callPackage ../development/python-modules/faster-whisper { };
 
+  fasthtml = callPackage ../development/python-modules/fasthtml { };
+
   fastimport = callPackage ../development/python-modules/fastimport { };
 
   fastjet = toPythonModule (pkgs.fastjet.override {
