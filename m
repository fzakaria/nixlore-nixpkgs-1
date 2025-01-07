From: "Neal Fennimore" <hi@neal.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pytest-homeassistant-custom-component: init at 0.13.203
Date: Tue, 07 Jan 2025 17:38:14 +0000
Message-ID: <371866.patch.7971e368d9df@nixpkgs.nixlore.dev>
In-Reply-To: <371866@nixpkgs.nixlore.dev>
References: <371866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371866/commits/7971e368d9df54cc651ca708c8c65bbd97116a97
X-GitHub-Login: nealfennimore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-homeassistant-custom-component/default.nix

diff --git a/pkgs/development/python-modules/pytest-homeassistant-custom-component/default.nix b/pkgs/development/python-modules/pytest-homeassistant-custom-component/default.nix
new file mode 100644
index 000000000000..d475b3833263
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-homeassistant-custom-component/default.nix
@@ -0,0 +1,24 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-homeassistant-custom-component";
+  version = "0.13.203";
+
+  src = fetchFromGitHub {
+    owner = "MatthewFlamm";
+    repo = "pytest-homeassistant-custom-component";
+    rev = "${version}";
+    sha256 = "sha256-zxP/j6o4x9VjngTIoTDeTciNVav25OmGA6mFgf42bEk=";
+  };
+
+  meta = {
+    description = "Package to automatically extract testing plugins from Home Assistant for custom component testing";
+    homepage = "https://github.com/MatthewFlamm/pytest-homeassistant-custom-component";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nealfennimore ];
+  };
+}
