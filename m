From: "Fang-Pen Lin" <hello@fangpenlin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-playground: init at 1.0.1
Date: Sat, 22 Feb 2025 08:12:07 +0000
Message-ID: <384171.patch.493c8654e56a@nixpkgs.nixlore.dev>
In-Reply-To: <384171@nixpkgs.nixlore.dev>
References: <384171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384171/commits/493c8654e56ace37d295afb0daa507bbb52cb670
X-GitHub-Login: fangpenlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-playground/package.nix | 53 ++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-playground/package.nix

diff --git a/pkgs/by-name/ni/nix-playground/package.nix b/pkgs/by-name/ni/nix-playground/package.nix
new file mode 100644
index 000000000000..68d5622b0bc7
--- /dev/null
+++ b/pkgs/by-name/ni/nix-playground/package.nix
@@ -0,0 +1,53 @@
+{
+  cacert,
+  fetchFromGitHub,
+  lib,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "nix-playground";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LaunchPlatform";
+    repo = "nix-playground";
+    tag = version;
+    hash = "sha256-uAQoJmhsTJZ4IW8Zzamq4zW+MT6k5ZrB7g+YsWFpKVs=";
+  };
+
+  build-system = with python3.pkgs; [
+    hatchling
+  ];
+
+  dependencies = with python3.pkgs; [
+    click
+    pygit2
+    rich
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # Disable tests that require nix store
+    "tests/acceptance/"
+  ];
+
+  # Tests require certificates
+  # https://github.com/NixOS/nixpkgs/pull/72544#issuecomment-582674047
+  SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+  pythonImportsCheck = [ "nix_playground" ];
+
+  meta = {
+    description = "Command line tools for patching nixpkgs package source code easily";
+    mainProgram = "np";
+    homepage = "https://github.com/LaunchPlatform/nix-playground";
+    changelog = "https://github.com/LaunchPlatform/nix-playground/releases/tag/${src.tag}";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ fangpen ];
+  };
+}
