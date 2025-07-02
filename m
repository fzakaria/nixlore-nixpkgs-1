From: "Victor Duarte" <zvictor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] claude-usage-monitor: init at 1.0.19-unstable-2024-06-30
Date: Wed, 02 Jul 2025 15:15:03 +0000
Message-ID: <421816.patch.3b002a3c2173@nixpkgs.nixlore.dev>
In-Reply-To: <421816@nixpkgs.nixlore.dev>
References: <421816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421816/commits/3b002a3c21736cfabc6e412993eb522aabef96af
X-GitHub-Login: zvictor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cl/claude-usage-monitor/package.nix       | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/cl/claude-usage-monitor/package.nix

diff --git a/pkgs/by-name/cl/claude-usage-monitor/package.nix b/pkgs/by-name/cl/claude-usage-monitor/package.nix
new file mode 100644
index 000000000000..c1f6ae917e9b
--- /dev/null
+++ b/pkgs/by-name/cl/claude-usage-monitor/package.nix
@@ -0,0 +1,54 @@
+{ lib
+, python3Packages
+, fetchFromGitHub
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "claude-usage-monitor";
+  version = "1.0.19-unstable-2024-06-30";
+
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "Maciek-roboblog";
+    repo = "Claude-Code-Usage-Monitor";
+    rev = "39a3b2f598eec1c1d1ec11ecfbe5b12ff7ac63a7";
+    hash = "sha256-uW4E0iufYE7jat7nwAJUrcW+bJmZvQxWW9opId7NP/0=";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    hatchling
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    pytz
+    rich
+  ];
+
+  # Tests require Claude API access and local data files
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "usage_analyzer"
+  ];
+
+  meta = with lib; {
+    description = "Real-time terminal monitoring tool for Claude AI token usage";
+    longDescription = ''
+      Claude Monitor is a real-time terminal application that tracks Claude AI token
+      usage by reading local usage data files. It provides live monitoring of token
+      consumption, burn rate analysis, and usage predictions without requiring
+      external API access or network connectivity.
+
+      The tool reads usage metadata from local JSONL files that Claude Desktop
+      automatically creates, ensuring privacy by only accessing usage statistics
+      rather than conversation content.
+    '';
+    homepage = "https://github.com/Maciek-roboblog/Claude-Code-Usage-Monitor";
+    changelog = "https://github.com/Maciek-roboblog/Claude-Code-Usage-Monitor/blob/main/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+    mainProgram = "claude-monitor";
+    platforms = platforms.unix;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aaad152d625b..8b6c29a8eaee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -364,6 +364,8 @@ with pkgs;
     stdenv = clangStdenv;
   };
 
+  claude-usage-monitor = callPackage ../by-name/cl/claude-usage-monitor { };
+
   cope = callPackage ../by-name/co/cope/package.nix {
     perl = perl538;
     perlPackages = perl538Packages;
