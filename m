From: "Ethan Rooke" <ethan@roo.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toml2nix-py: init at 1.0.0
Date: Tue, 15 Jul 2025 17:47:48 +0000
Message-ID: <425515.patch.296b2f31f9ae@nixpkgs.nixlore.dev>
In-Reply-To: <425515@nixpkgs.nixlore.dev>
References: <425515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425515/commits/296b2f31f9ae64b20bf1a510cb4d64ef600704f1
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toml2nix-py/package.nix | 29 +++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/to/toml2nix-py/package.nix

diff --git a/pkgs/by-name/to/toml2nix-py/package.nix b/pkgs/by-name/to/toml2nix-py/package.nix
new file mode 100644
index 000000000000..7d0d0b86201c
--- /dev/null
+++ b/pkgs/by-name/to/toml2nix-py/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "toml2nix-py";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "erooke";
+    repo = "toml2nix";
+    tag = "v${version}";
+    hash = "sha256-9v5oyVcfaZ8l+YrPQSKJezIZJ/uF9Mew9hocm3nggVI=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  meta = {
+    description = "Convert toml config files to nix";
+    mainProgram = "toml2nix";
+    homepage = "https://github.com/erooke/toml2nix";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ erooke ];
+  };
+}
