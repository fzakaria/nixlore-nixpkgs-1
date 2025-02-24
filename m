From: =?utf-8?q?Stefan_N=C3=BCrnberger?= <stefan.nuernberger@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lavacli: init at 2.2.0
Date: Mon, 24 Feb 2025 20:20:15 +0000
Message-ID: <384855.patch.a0ce21f5a6dc@nixpkgs.nixlore.dev>
In-Reply-To: <384855@nixpkgs.nixlore.dev>
References: <384855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384855/commits/a0ce21f5a6dc84a5b70f0893667a798b2b7c8832
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lavacli/package.nix | 44 +++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/la/lavacli/package.nix

diff --git a/pkgs/by-name/la/lavacli/package.nix b/pkgs/by-name/la/lavacli/package.nix
new file mode 100644
index 000000000000..0e411aab449a
--- /dev/null
+++ b/pkgs/by-name/la/lavacli/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitLab,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "lavacli";
+  version = "2.2.0";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "lava";
+    repo = "lavacli";
+    tag = "v${version}";
+    hash = "sha256-Pfsf2a5y3rpoTGY3PmNdq9ojSjBVBfawz/LTQmIQ2vU=";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+  ];
+
+  dependencies = with python3.pkgs; [
+    aiohttp
+    jinja2
+    requests
+    ruamel-yaml
+    voluptuous
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+    pyzmq
+  ];
+
+  meta = {
+    description = "Command line tool to interact with one or many LAVA instances using XML-RPC";
+    homepage = "https://lava.gitlab.io/lavacli/";
+    changelog = "https://gitlab.com/lava/lavacli/-/commits/v${version}?ref_type=tags";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ snu ];
+    mainProgram = "lavacli";
+  };
+}
