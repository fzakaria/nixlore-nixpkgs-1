From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] steamctl: init at 0.9.5
Date: Tue, 10 Sep 2024 20:28:40 +0000
Message-ID: <341095.patch.4c96e9ae8f6b@nixpkgs.nixlore.dev>
In-Reply-To: <341095@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095/commits/4c96e9ae8f6b9fa5026bb1f33f7bda2bb82a59f4
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steamctl/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/st/steamctl/package.nix

diff --git a/pkgs/by-name/st/steamctl/package.nix b/pkgs/by-name/st/steamctl/package.nix
new file mode 100644
index 000000000000..47478618f9ce
--- /dev/null
+++ b/pkgs/by-name/st/steamctl/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "steamctl";
+  version = "0.9.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ValvePython";
+    repo = "steamctl";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-reNch5MP31MxyaeKUlANfizOXZXjtIDeSM1kptsWqkc=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+  dependencies = with python3Packages; [
+    steam
+    appdirs
+    argcomplete
+    tqdm
+    arrow
+    pyqrcode
+    vpk
+    beautifulsoup4
+  ];
+
+  meta = {
+    description = "A CLI utility to interface with Steam";
+    homepage = "https://github.com/ValvePython/steamctl"; # GitHub's homepage is set to PyPi listing, PyPi listing's homepage is set to GitHub
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
