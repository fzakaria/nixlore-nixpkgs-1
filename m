From: "joyanhui" <joyanhui@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add code-windsurf package
Date: Sat, 08 Feb 2025 08:12:06 +0000
Message-ID: <380293.patch.a4c9ac9c7f20@nixpkgs.nixlore.dev>
In-Reply-To: <380293@nixpkgs.nixlore.dev>
References: <380293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380293/commits/a4c9ac9c7f207d9c67b897a387a867ebdbd8f380
X-GitHub-Login: joyanhui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-windsurf/package.nix | 38 +++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/co/code-windsurf/package.nix

diff --git a/pkgs/by-name/co/code-windsurf/package.nix b/pkgs/by-name/co/code-windsurf/package.nix
new file mode 100644
index 000000000000..ed9d8bed840e
--- /dev/null
+++ b/pkgs/by-name/co/code-windsurf/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  callPackage,
+  pkgs,
+  ...
+}:
+let
+  # Define version and source information
+  version = "1.2.6";
+  sha256 = "sha256-rXHrArkwLUzxQTwKg3Y/Rf5FXlvnTunhR3vqLoWgLKo="; # Change variable name from sha256Hash to sha256
+in
+
+callPackage (pkgs.path + "/pkgs/applications/editors/vscode/generic.nix") {
+  pname = "code-windsurf";
+  version = version;
+  src = pkgs.fetchurl {
+    inherit sha256;
+    url = "https://windsurf-stable.codeiumdata.com/linux-x64/stable/d08b8ea13d580d24be204c76e5dd1651d7234cd2/Windsurf-linux-x64-${version}.tar.gz";
+  };
+  sourceRoot = "Windsurf";
+  executableName = "windsurf";
+  commandLineArgs = "";
+  meta = with lib; {
+    description = "Windsurf - AI-powered code editor built on vscode";
+    longDescription = "The Windsurf Editor is built for the way AI is meant to work with humans. Everything you love in Codeium and more, with unmatched performance and a user experience that keeps you in the flow.";
+    homepage = "https://codeium.com/";
+    changelog = "https://codeium.com/changelog";
+    license = licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+    ];
+    mainProgram = "windsurf";
+    maintainers = with maintainers; [ joyanhui ];
+  };
+  updateScript = "";
+  longName = "Windsurf - Agentic IDE";
+  shortName = "windsurf";
+}
