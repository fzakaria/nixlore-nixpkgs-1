From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typeinc: init at 1.0.1
Date: Fri, 20 Jun 2025 08:20:57 +0000
Message-ID: <418369.patch.1e52bfac959e@nixpkgs.nixlore.dev>
In-Reply-To: <418369@nixpkgs.nixlore.dev>
References: <418369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418369/commits/1e52bfac959ef8f43ddd0f48d4d1879a1d663d88
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typeinc/package.nix | 48 +++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ty/typeinc/package.nix

diff --git a/pkgs/by-name/ty/typeinc/package.nix b/pkgs/by-name/ty/typeinc/package.nix
new file mode 100644
index 000000000000..a38ab3d9adf6
--- /dev/null
+++ b/pkgs/by-name/ty/typeinc/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  nix-update-script,
+  installShellFiles,
+  versionCheckHook,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "typeinc";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "AnirudhG07";
+    repo = "Typeinc";
+    tag = "v${version}";
+    hash = "sha256-p549vz4PoZgFybu/X/6BZfEnQAeQEA1jZAgqB5nD5UM=";
+  };
+
+  pyproject = true;
+  build-system = [ python3Packages.hatchling ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  dependencies = with python3Packages; [
+    setuptools
+    pyttsx3
+    pyperclip
+    keyboard
+  ];
+
+  postInstall = ''
+    installManPage docs/man/typeinc.1
+  '';
+
+  nativeCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal tool to test your typing speed with various difficulty levels";
+    homepage = "https://github.com/AnirudhG07/Typeinc";
+    mainProgram = "typeinc";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ lonerOrz ];
+  };
+}
