From: "MikeHorn-git" <MikeHornProton@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regrippy: init at 2.0.1
Date: Fri, 30 May 2025 14:36:25 +0000
Message-ID: <412366.patch.f76e058136cc@nixpkgs.nixlore.dev>
In-Reply-To: <412366@nixpkgs.nixlore.dev>
References: <412366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412366/commits/f76e058136cc0c3ca0bbb9f0cd1f44d9fc9079ff
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regrippy/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/re/regrippy/package.nix

diff --git a/pkgs/by-name/re/regrippy/package.nix b/pkgs/by-name/re/regrippy/package.nix
new file mode 100644
index 000000000000..b19223c37059
--- /dev/null
+++ b/pkgs/by-name/re/regrippy/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication {
+  pname = "regippy";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "airbus-cert";
+    repo = "regrippy";
+    rev = "05c9db999853c47af1d15f92f1a34aa2441e8882";
+    hash = "sha256-gS7qVPlXwn6UXRXPN5ahPmQL3JpwmESUEi0KKAzOo+8=";
+  };
+
+  postInstall = ''
+    mv $out/bin/regrip.py $out/bin/regrippy
+  '';
+
+  build-system = [ python3.pkgs.setuptools ];
+
+  dependencies = [
+    python3.pkgs.importlib-resources
+    python3.pkgs.python-registry
+  ];
+
+  meta = {
+    description = "Modern Python-3-based alternative to RegRipper";
+    homepage = "https://github.com/airbus-cert/regrippy";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mikehorn ];
+    mainProgram = "regrippy";
+  };
+}
