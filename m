From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.bosch-alarm-mode2: init at 0.4.3
Date: Tue, 01 Apr 2025 05:11:57 +0000
Message-ID: <395074.patch.6cc8cbc95478@nixpkgs.nixlore.dev>
In-Reply-To: <395074@nixpkgs.nixlore.dev>
References: <395074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395074/commits/6cc8cbc9547838d9286b25704b2298fa97df70c2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bosch-alarm-mode2/default.nix             | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/bosch-alarm-mode2/default.nix

diff --git a/pkgs/development/python-modules/bosch-alarm-mode2/default.nix b/pkgs/development/python-modules/bosch-alarm-mode2/default.nix
new file mode 100644
index 000000000000..b9b3e6501c57
--- /dev/null
+++ b/pkgs/development/python-modules/bosch-alarm-mode2/default.nix
@@ -0,0 +1,34 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  lib,
+}:
+
+buildPythonPackage rec {
+  pname = "bosch-alarm-mode2";
+  version = "0.4.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mag1024";
+    repo = "bosch-alarm-mode2";
+    tag = "v${version}";
+    hash = "sha256-bVLwEPWpdCuLanEOAykvvVnL8C8JvOrbcVic/kV15BE=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  pythonImportsCheck = [ "bosch_alarm_mode2" ];
+
+  meta = {
+    description = "Async Python library for interacting with Bosch Alarm Panels supporting the 'Mode 2' API";
+    homepage = "https://github.com/mag1024/bosch-alarm-mode2";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ef9e19f4662..4785dbf56ab1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1979,6 +1979,8 @@ self: super: with self; {
 
   bork = callPackage ../development/python-modules/bork { };
 
+  bosch-alarm-mode2 = callPackage ../development/python-modules/bosch-alarm-mode2 { };
+
   boschshcpy = callPackage ../development/python-modules/boschshcpy { };
 
   boto3 = callPackage ../development/python-modules/boto3 { };
