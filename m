From: "iofq" <cjriddz@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python312Packages.asynckivy: init at 0.9.3
Date: Mon, 19 May 2025 04:16:17 +0000
Message-ID: <408590.patch.97367850d7c5@nixpkgs.nixlore.dev>
In-Reply-To: <408590@nixpkgs.nixlore.dev>
References: <408590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408590/commits/97367850d7c516774f04a6def63f4fab6780e8e2
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asynckivy/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/asynckivy/default.nix

diff --git a/pkgs/development/python-modules/asynckivy/default.nix b/pkgs/development/python-modules/asynckivy/default.nix
new file mode 100644
index 000000000000..44ff43e139ca
--- /dev/null
+++ b/pkgs/development/python-modules/asynckivy/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  uv-build,
+  asyncgui,
+  kivy,
+}:
+buildPythonPackage rec {
+  pname = "asynckivy";
+  version = "v0.9.3";
+  pyproject = true;
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "asyncgui";
+    repo = "asynckivy";
+    rev = version;
+    hash = "sha256-azGeruQQ6Ghg+P9AEyNrIgxB+RtF9U1BY+5hMXSJ8uc=";
+  };
+
+  build-system = [
+    uv-build
+  ];
+
+  dependencies = [
+    asyncgui
+    kivy
+  ];
+  pythonRelaxDeps = [ "asyncgui" ];
+
+  doChecks = false; # Tests require an available video device
+
+  meta = with lib; {
+    description = "Async library for Kivy";
+    homepage = "https://asyncgui.github.io/asynckivy";
+    license = licenses.mit;
+    maintainers = with maintainers; [ iofq ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 801d8e0531b5..235c6c2028bd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1114,6 +1114,8 @@ self: super: with self; {
 
   asyncio-throttle = callPackage ../development/python-modules/asyncio-throttle { };
 
+  asynckivy = callPackage ../development/python-modules/asynckivy { };
+
   asyncmy = callPackage ../development/python-modules/asyncmy { };
 
   asyncpg = callPackage ../development/python-modules/asyncpg { };
