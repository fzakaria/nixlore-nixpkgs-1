From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waymore: init at 4.7
Date: Fri, 20 Dec 2024 13:36:14 +0000
Message-ID: <366822.patch.ab9f4b1ab35f@nixpkgs.nixlore.dev>
In-Reply-To: <366822@nixpkgs.nixlore.dev>
References: <366822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366822/commits/ab9f4b1ab35f9d566a16789163049c8995a8dc9f
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

waymore: remove versionCheckHook

waymore: add passthru tests
---
 pkgs/by-name/wa/waymore/package.nix | 51 +++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/wa/waymore/package.nix

diff --git a/pkgs/by-name/wa/waymore/package.nix b/pkgs/by-name/wa/waymore/package.nix
new file mode 100644
index 000000000000..155e5c3c97ef
--- /dev/null
+++ b/pkgs/by-name/wa/waymore/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  waymore,
+  testers,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "waymore";
+  version = "4.7";
+
+  src = fetchFromGitHub {
+    owner = "xnl-h4ck3r";
+    repo = "waymore";
+    tag = "v${version}";
+    hash = "sha256-oaswuXQPdAl2XExwEWnSN15roqNj9OVUr1Y1vsX461o=";
+  };
+
+  preBuild = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    requests
+    termcolor
+    pyyaml
+    psutil
+    uritools
+    tldextract
+  ];
+
+  passthru.tests.version = testers.testVersion {
+    package = waymore;
+    command = "waymore --version";
+    version = "Waymore - v${version}";
+  };
+
+  meta = {
+    description = "Find way more from the Wayback Machine";
+    homepage = "https://github.com/xnl-h4ck3r/waymore";
+    changelog = "https://github.com/xnl-h4ck3r/waymore/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "waymore";
+  };
+}
