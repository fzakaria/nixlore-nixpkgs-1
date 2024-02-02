From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matrix-zulip-bridge: init at 0.4.1
Date: Fri, 02 Feb 2024 06:12:41 +0000
Message-ID: <285702.patch.4f834f23e445@nixpkgs.nixlore.dev>
In-Reply-To: <285702@nixpkgs.nixlore.dev>
References: <285702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285702/commits/4f834f23e445907f1428edd1b1cec944e98c2348
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/GearKite/MatrixZulipBridge
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 .../ma/matrix-zulip-bridge/package.nix        | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ma/matrix-zulip-bridge/package.nix

diff --git a/pkgs/by-name/ma/matrix-zulip-bridge/package.nix b/pkgs/by-name/ma/matrix-zulip-bridge/package.nix
new file mode 100644
index 000000000000..8aa201245d4d
--- /dev/null
+++ b/pkgs/by-name/ma/matrix-zulip-bridge/package.nix
@@ -0,0 +1,52 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "matrix-zulip-bridge";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "GearKite";
+    repo = "MatrixZulipBridge";
+    rev = "v${version}";
+    hash = "sha256-5bDqZb8xx5SjThZUSmOcctwo6B15cjkIwA26QNfED2A=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'markdownify = "^0.10"' 'markdownify = "^0.11"' \
+      --replace 'ruamel-yaml = ">=0.16, <0.18"' 'ruamel-yaml = ">=0.16, <0.19"' \
+      --replace 'zulip-emoji-mapping = "^1.0.1"' 'zulip-emoji-mapping = "*"' \
+  '';
+
+  nativeBuildInputs = [
+    python3.pkgs.poetry-core
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    bidict
+    coloredlogs
+    emoji
+    markdown
+    markdownify
+    mautrix
+    pytest-cov
+    python-dotenv
+    ruamel-yaml
+    zulip
+    zulip-emoji-mapping
+  ];
+
+  pythonImportsCheck = [ "matrixzulipbridge" ];
+
+  meta = with lib; {
+    description = "";
+    homepage = "https://github.com/GearKite/MatrixZulipBridge";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ raitobezarius ];
+    mainProgram = "matrix-zulip-bridge";
+  };
+}
