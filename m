From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mazette: init at 0.2.0
Date: Sat, 10 May 2025 15:30:47 +0000
Message-ID: <405920.patch.4f8c5b705f28@nixpkgs.nixlore.dev>
In-Reply-To: <405920@nixpkgs.nixlore.dev>
References: <405920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405920/commits/4f8c5b705f28d77c08e0682cf8398059d8bd71f8
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mazette/package.nix | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ma/mazette/package.nix

diff --git a/pkgs/by-name/ma/mazette/package.nix b/pkgs/by-name/ma/mazette/package.nix
new file mode 100644
index 000000000000..05ee7f823d11
--- /dev/null
+++ b/pkgs/by-name/ma/mazette/package.nix
@@ -0,0 +1,43 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "mazette";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "freedomofpress";
+    repo = "mazette";
+    tag = "0.2.0";
+    hash = "sha256-m0D6VP98uIOmG1YTG5S3omcXWVO3nOdFetasf6SZ+RQ=";
+  };
+
+  build-system = [
+    python3Packages.hatchling
+  ];
+
+  dependencies = [
+    python3Packages.colorama
+    python3Packages.platformdirs
+    python3Packages.requests
+    python3Packages.semver
+    python3Packages.toml
+  ];
+
+  meta = {
+    description = "Manage assets from GitHub releases";
+    homepage = "https://github.com/freedomofpress/mazette";
+    license = [
+      lib.licenses.asl20
+      lib.licenses.mit
+    ];
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.keysmashes ];
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    mainProgram = "mazette";
+  };
+}
