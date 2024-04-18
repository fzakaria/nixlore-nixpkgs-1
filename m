From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.steam: init at 1.4.4
Date: Thu, 18 Apr 2024 01:32:18 +0000
Message-ID: <304943.patch.d892457cb078@nixpkgs.nixlore.dev>
In-Reply-To: <304943@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943/commits/d892457cb078042bb063f1f28b0094c37b836ac0
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/steam/default.nix          | 83 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/development/python-modules/steam/default.nix

diff --git a/pkgs/development/python-modules/steam/default.nix b/pkgs/development/python-modules/steam/default.nix
new file mode 100644
index 000000000000..a07364a0fc83
--- /dev/null
+++ b/pkgs/development/python-modules/steam/default.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  cachetools,
+  gevent,
+  gevent-eventemitter,
+  mock,
+  protobuf,
+  pycryptodomex,
+  pyyaml,
+  requests,
+  six,
+  vcrpy,
+  vdf,
+  win-inet-pton,
+}:
+buildPythonPackage rec {
+  pname = "steam";
+  version = "1.4.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ValvePython";
+    repo = "steam";
+    rev = "v${version}";
+    hash = "sha256-OY04GsX3KMPvpsQl8sUurzFyJu+JKpES8B0iD6Z5uyw=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    cachetools
+    gevent
+    gevent-eventemitter
+    protobuf
+    pycryptodomex
+    requests
+    six
+    vdf
+    win-inet-pton
+  ];
+
+  nativeCheckInputs = [
+    mock
+    vcrpy
+    pyyaml
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    "--ignore=tests/test_webapi.py"
+    "--deselect=tests/test_steamid.py::steamid_functions::test_steam64_from_url"
+  ];
+
+  pythonImportsCheck = [
+    "steam"
+    "steam.client"
+    "steam.core"
+    "steam.enums"
+    "steam.exceptions"
+    "steam.game_servers"
+    "steam.globalid"
+    "steam.guard"
+    "steam.monkey"
+    "steam.steamid"
+    "steam.webapi"
+    "steam.webauth"
+    "steam.utils"
+  ];
+
+  meta = with lib; {
+    description = "Python package for interacting with Steam";
+    homepage = "https://github.com/ValvePython/steam";
+    changelog = "https://github.com/ValvePython/steam/blob/${src.rev}/CHANGES.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [vinnymeller];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8e9f90677420..e93fde4eb474 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14472,6 +14472,8 @@ self: super: with self; {
 
   stdlibs = callPackage ../development/python-modules/stdlibs { };
 
+  steam = callPackage ../development/python-modules/steam { };
+
   steamodd = callPackage ../development/python-modules/steamodd { };
 
   steamship = callPackage ../development/python-modules/steamship { };
