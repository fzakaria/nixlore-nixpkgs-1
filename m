From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] regolith-rofication: init at 1.5.0
Date: Mon, 10 Mar 2025 06:39:58 +0000
Message-ID: <388609.patch.75c769acdc7b@nixpkgs.nixlore.dev>
In-Reply-To: <388609@nixpkgs.nixlore.dev>
References: <388609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388609/commits/75c769acdc7b2f7c29dbf19ea144105f069a664d
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../re/regolith-rofication/package.nix        | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/re/regolith-rofication/package.nix

diff --git a/pkgs/by-name/re/regolith-rofication/package.nix b/pkgs/by-name/re/regolith-rofication/package.nix
new file mode 100644
index 000000000000..e347d9823bb0
--- /dev/null
+++ b/pkgs/by-name/re/regolith-rofication/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "regolith-rofication";
+  version = "1.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "regolith-linux";
+    repo = "regolith-rofication";
+    rev = "v${version}";
+    hash = "sha256-Bn57hHuW1yGxBBSiqXCIAbhB5ayY9TvZ8Mfn8I47y8E=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [dbus-python pygobject3];
+
+  build-system = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  pythonImportsCheck = [
+    "rofication"
+  ];
+
+  meta = {
+    description = "Notification system that provides a Rofi front-end";
+    homepage = "https://github.com/regolith-linux/regolith-rofication";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ sandptel ];
+    mainProgram = "rofication-daemon";
+  };
+}
\ No newline at end of file
