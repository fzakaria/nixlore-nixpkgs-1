From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fertilizer: init at 0.3.0
Date: Sat, 21 Dec 2024 03:00:54 +0000
Message-ID: <366988.patch.3fde601cf079@nixpkgs.nixlore.dev>
In-Reply-To: <366988@nixpkgs.nixlore.dev>
References: <366988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366988/commits/3fde601cf079f640feacfd0d323420b013635f11
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fertilizer/package.nix | 43 ++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/fe/fertilizer/package.nix

diff --git a/pkgs/by-name/fe/fertilizer/package.nix b/pkgs/by-name/fe/fertilizer/package.nix
new file mode 100644
index 000000000000..1f5a01d80666
--- /dev/null
+++ b/pkgs/by-name/fe/fertilizer/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "fertilizer";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "moleculekayak";
+    repo = "fertilizer";
+    tag = "v${version}";
+    hash = "sha256-sDoAjEiKxHf+HtFLZr6RwuXN+rl0ZQnFUoQ09QiE6Xc=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    bencoder
+    colorama
+    flask
+    requests
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  pythonImportsCheck = [ "fertilizer" ];
+
+  meta = {
+    description = "Cross-seeding tool for music";
+    homepage = "https://github.com/moleculekayak/fertilizer";
+    changelog = "https://github.com/moleculekayak/fertilizer/releases";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ambroisie ];
+    mainProgram = "fertilizer";
+  };
+}
