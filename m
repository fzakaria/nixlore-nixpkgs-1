From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] adjustor: init at 3.5.2
Date: Tue, 08 Oct 2024 12:28:26 +0000
Message-ID: <347279.patch.19bc9158813a@nixpkgs.nixlore.dev>
In-Reply-To: <347279@nixpkgs.nixlore.dev>
References: <347279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347279/commits/19bc9158813a296c5e820e3527ddd5e3dbe54a9c
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adjustor/package.nix | 38 ++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ad/adjustor/package.nix

diff --git a/pkgs/by-name/ad/adjustor/package.nix b/pkgs/by-name/ad/adjustor/package.nix
new file mode 100644
index 000000000000..d67cf309f471
--- /dev/null
+++ b/pkgs/by-name/ad/adjustor/package.nix
@@ -0,0 +1,38 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3,
+}:
+python3.pkgs.buildPythonApplication rec {
+  pname = "adjustor";
+  version = "3.5.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hhd-dev";
+    repo = "adjustor";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-9ONWKI68Llh36giIS6nVKNrZYmNAGMfwW2vgPMFuwXM=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    setuptools
+    rich
+    pyroute2
+    fuse
+    pygobject3
+    dbus-python
+  ];
+
+  # This package doesn't have upstream tests.
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/hhd-dev/adjustor/";
+    description = "Adjustor TDP plugin for Handheld Daemon";
+    platforms = platforms.linux;
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ toast ];
+    mainProgram = "hhd";
+  };
+}
