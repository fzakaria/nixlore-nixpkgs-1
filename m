From: "Aaditya Watwe" <aaditya.watwe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Create the sdwire CLI python package (#6)
Date: Tue, 06 May 2025 17:24:47 +0000
Message-ID: <404689.patch.0ab90ffa4bd6@nixpkgs.nixlore.dev>
In-Reply-To: <404689@nixpkgs.nixlore.dev>
References: <404689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404689/commits/0ab90ffa4bd6f2d0bcf7405190f322bcfe6c3154
X-GitHub-Login: watwea-heaviside
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the `sdwire-cli` and `adafruit-board-toolkit` (dependency for sdwire) python package(s).

Result of running to list the connected SDWire3 on a Linux NixOS laptop:
```
$ sudo nix run /data/awatwe/sources/forks/nixpkgs/#python3Packages.sdwire -- --debug list
Serial			Product Info		Block Dev
20120501030900000:1.108	[0bda::0316]		/dev/sda

$ lsblk | grep sda
sda                                             8:0    1  29.7G  0 disk
├─sda1                                          8:1    1    32M  0 part  /run/media/awatwe/BOOT
└─sda2                                          8:2    1   3.7G  0 part  /run/media/awatwe/rootfs

$ sudo nix run /data/awatwe/sources/forks/nixpkgs/#python3Packages.sdwire -- --debug switch target
INFO:sdwire.backend.utils:1 sdwire/sdwirec device detected

$ lsblk | grep sda

$ sudo nix run /data/awatwe/sources/forks/nixpkgs/#python3Packages.sdwire -- --debug switch host
INFO:sdwire.backend.utils:1 sdwire/sdwirec device detected

$ lsblk | grep sda
sda                                             8:0    1  29.7G  0 disk
├─sda1                                          8:1    1    32M  0 part  /run/media/awatwe/BOOT
└─sda2                                          8:2    1   3.7G  0 part  /run/media/awatwe/rootfs

$ sudo nix run /data/awatwe/sources/forks/nixpkgs/#python3Packages.sdwire -- --debug list
Serial			Product Info		Block Dev
20120501030900000:1.108	[0bda::0316]		/dev/sda
```
---
 maintainers/maintainer-list.nix               |  6 +++
 .../python-modules/sdwire-cli/default.nix     | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 3 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/sdwire-cli/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 73941cecfc3d..4e7db21357bd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26045,6 +26045,12 @@
     githubId = 93639059;
     name = "wattmto";
   };
+  watwea = {
+    email = "aaditya.watwe@gmail.com";
+    github = "watwea";
+    githubId = 45186715;
+    name = "Aaditya Watwe";
+  };
   waynr = {
     name = "Wayne Warren";
     email = "wayne.warren.s@gmail.com";
diff --git a/pkgs/development/python-modules/sdwire-cli/default.nix b/pkgs/development/python-modules/sdwire-cli/default.nix
new file mode 100644
index 000000000000..c05799945a3c
--- /dev/null
+++ b/pkgs/development/python-modules/sdwire-cli/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  adafruit-board-toolkit,
+  buildPythonPackage,
+  click,
+  fetchFromGitHub,
+  poetry-core,
+  pyftdi,
+  pyudev,
+  pyusb,
+  pythonOlder,
+  semver,
+  ...
+}@args:
+
+buildPythonPackage rec {
+  pname = "sdwire";
+  version = "0.2.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "Badger-Embedded";
+    repo = "sdwire-cli";
+    rev = "0.2.3";
+    hash = "sha256-xsNKBOpJAtS02++dEfKZ2fVYDie6ycr9Xm9FO4uedMk=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    adafruit-board-toolkit
+    click
+    pyftdi
+    pyudev
+    pyusb
+    semver
+  ];
+
+  pythonRelaxDeps = [ "pyftdi" ];
+
+  pythonImportsCheck = [ "sdwire" ];
+
+  meta = with lib; {
+    description = "CLI for Badgerd SDWire Devices";
+    homepage = "https://github.com/Badger-Embedded/sdwire-cli";
+    changelog = "https://github.com/Badger-Embedded/sdwire-cli/releases/tag/${version}";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ watwea ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0eb34fc8f6f..b8240c213e8a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15568,6 +15568,10 @@ self: super: with self; {
 
   sdnotify = callPackage ../development/python-modules/sdnotify { };
 
+  sdwire = sdwire-cli;
+
+  sdwire-cli = callPackage ../development/python-modules/sdwire-cli { };
+
   seaborn = callPackage ../development/python-modules/seaborn { };
 
   seabreeze = callPackage ../development/python-modules/seabreeze { };
