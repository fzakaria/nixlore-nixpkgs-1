From: "Nikita Uvarov" <uv.nikita@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.somweb: init at 1.2.1
Date: Wed, 07 Aug 2024 10:17:20 +0000
Message-ID: <332967.patch.d5e5482fb4ea@nixpkgs.nixlore.dev>
In-Reply-To: <332967@nixpkgs.nixlore.dev>
References: <332967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332967/commits/d5e5482fb4ead0861c524fb5f559dd4a00616551
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/somweb/default.nix         | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/somweb/default.nix

diff --git a/pkgs/development/python-modules/somweb/default.nix b/pkgs/development/python-modules/somweb/default.nix
new file mode 100644
index 000000000000..7abe33c14bf3
--- /dev/null
+++ b/pkgs/development/python-modules/somweb/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "somweb";
+  version = "1.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "taarskog";
+    repo = "pySOMweb";
+    rev = "v${version}";
+    hash = "sha256-cLKEKDCMK7lCtbmj2KbhgJUCZpPnPI5tZvO5L+ey8qI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    requests
+  ];
+
+  pythonImportsCheck = [ "somweb" ];
+
+  doCheck = false; # no tests
+
+  meta = with lib; {
+    changelog = "https://github.com/taarskog/pySOMweb/releases/tag/v${version}";
+    description = "A client library to control garage door operators produced by SOMMER through their SOMweb device";
+    homepage = "https://github.com/taarskog/pysomweb";
+    license = licenses.mit;
+    maintainers = with maintainers; [ uvnikita ];
+    mainProgram = "somweb";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aaf2f372f3e3..10732f8b37c0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14584,6 +14584,8 @@ self: super: with self; {
 
   somfy-mylink-synergy = callPackage ../development/python-modules/somfy-mylink-synergy { };
 
+  somweb = callPackage ../development/python-modules/somweb { };
+
   sonarr = callPackage ../development/python-modules/sonarr { };
 
   sonos-websocket = callPackage ../development/python-modules/sonos-websocket { };
