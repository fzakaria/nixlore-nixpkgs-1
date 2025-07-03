From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.fasthtml: init at 0.12.21
Date: Thu, 03 Jul 2025 10:07:48 +0000
Message-ID: <422035.patch.c69f0d02c057@nixpkgs.nixlore.dev>
In-Reply-To: <422035@nixpkgs.nixlore.dev>
References: <422035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422035/commits/c69f0d02c05772d9136d654e76edc8465662ad98
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fasthtml/default.nix       | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/fasthtml/default.nix

diff --git a/pkgs/development/python-modules/fasthtml/default.nix b/pkgs/development/python-modules/fasthtml/default.nix
new file mode 100644
index 000000000000..582f00219af1
--- /dev/null
+++ b/pkgs/development/python-modules/fasthtml/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  nix-update-script,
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
+  version = "0.12.21";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AnswerDotAI";
+    repo = "fasthtml";
+    rev = version;
+    hash = "sha256-atumS2tbOEzSiqizVlU1AvBXHMuTIJhNeQTMVfz1fkY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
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
+  pythonImportsCheck = [
+    "fasthtml"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "The fastest way to create an HTML app";
+    homepage = "https://github.com/AnswerDotAI/fasthtml";
+    changelog = "https://github.com/AnswerDotAI/fasthtml/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ x123 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dbc919baf9d7..01154612e7b0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4930,6 +4930,8 @@ self: super: with self; {
 
   fastexcel = callPackage ../development/python-modules/fastexcel { };
 
+  fasthtml = callPackage ../development/python-modules/fasthtml { };
+
   fastimport = callPackage ../development/python-modules/fastimport { };
 
   fastjet = callPackage ../development/python-modules/fastjet { };
