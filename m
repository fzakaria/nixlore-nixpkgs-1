From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vermin: init a 1.6.0
Date: Sat, 16 Nov 2024 08:43:43 +0000
Message-ID: <356403.patch.09da4761e124@nixpkgs.nixlore.dev>
In-Reply-To: <356403@nixpkgs.nixlore.dev>
References: <356403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356403/commits/09da4761e12433446529d72b12ee7371770949e6
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vermin/package.nix | 40 ++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ve/vermin/package.nix

diff --git a/pkgs/by-name/ve/vermin/package.nix b/pkgs/by-name/ve/vermin/package.nix
new file mode 100644
index 000000000000..3fe5c63dc1e8
--- /dev/null
+++ b/pkgs/by-name/ve/vermin/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "vermin";
+  version = "1.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "netromdk";
+    repo = "vermin";
+    rev = "v${version}";
+    hash = "sha256-lgxYQ8oNfa0+8BUf3nRv0fcNLP+UATjz733ms3pM6gQ=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    setuptools
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    python runtests.py
+    runHook postCheck
+  '';
+
+  meta = {
+    mainProgram = "vermin";
+    homepage = "https://github.com/netromdk/vermin";
+    changelog = "https://github.com/netromdk/vermin/releases/tag/v${version}";
+    description = "Concurrently detect the minimum Python versions needed to run code";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.fidgetingbits ];
+  };
+}
