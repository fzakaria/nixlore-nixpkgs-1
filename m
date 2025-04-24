From: "Talha Can Havadar" <havadartalha@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdwire: init at 0.2.3-unstable-2025-04-24
Date: Thu, 24 Apr 2025 10:23:40 +0000
Message-ID: <401393.patch.be3a43fea509@nixpkgs.nixlore.dev>
In-Reply-To: <401393@nixpkgs.nixlore.dev>
References: <401393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401393/commits/be3a43fea5090fde0da06394e3e6ab68678732e3
X-GitHub-Login: talhaHavadar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sdwire: use 'lib' explicitly in meta

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 pkgs/by-name/sd/sdwire/package.nix | 50 ++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/sd/sdwire/package.nix

diff --git a/pkgs/by-name/sd/sdwire/package.nix b/pkgs/by-name/sd/sdwire/package.nix
new file mode 100644
index 000000000000..a1c4c9c37b90
--- /dev/null
+++ b/pkgs/by-name/sd/sdwire/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  # tests
+  runCommand,
+  sdwire,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "sdwire";
+  version = "0.2.3-unstable-2025-04-24";
+  pyproject = true;
+
+  disabled = python3.pkgs.pythonOlder "3.10";
+  src = fetchFromGitHub {
+    owner = "badger-embedded";
+    repo = "sdwire-cli";
+    rev = "1fb9678eb2459dc08c4feff24d6fa9072234cd19";
+    hash = "sha256-TYzgIqN595UIAXs1MrWAB8A5h/p4R38sGpcsxDDtUlk=";
+  };
+
+  nativeBuildInputs = with python3.pkgs; [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    click
+    pyusb
+    pyftdi
+    pyudev
+  ];
+
+  pythonImportsCheck = [ "sdwire" ];
+  passthru.tests = {
+    # make sure that sdwire --help is working as expected
+    help = runCommand "${pname}-test" { } ''
+      ${sdwire}/bin/sdwire --help
+      [ "$?" = "0" ] > $out
+    '';
+  };
+
+  meta = {
+    description = "CLI for Badgerd SDWire Devices";
+    mainProgram = "sdwire";
+    homepage = "https://github.com/Badger-Embedded/sdwire-cli";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ talhaHavadar ];
+  };
+}
