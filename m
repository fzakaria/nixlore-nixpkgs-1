From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] i3-swap-focus: init at 0.4.5
Date: Mon, 10 Mar 2025 10:06:52 +0000
Message-ID: <388654.patch.0daae8b72d5d@nixpkgs.nixlore.dev>
In-Reply-To: <388654@nixpkgs.nixlore.dev>
References: <388654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388654/commits/0daae8b72d5d35fc86b5fe8dbb8f38965ff5cd2d
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3-swap-focus/package.nix | 36 +++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/i3/i3-swap-focus/package.nix

diff --git a/pkgs/by-name/i3/i3-swap-focus/package.nix b/pkgs/by-name/i3/i3-swap-focus/package.nix
new file mode 100644
index 000000000000..9d868666415d
--- /dev/null
+++ b/pkgs/by-name/i3/i3-swap-focus/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "i3-swap-focus";
+  version = "0.4.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "olivierlemoal";
+    repo = "i3-swap-focus";
+    rev = version;
+    hash = "sha256-pSbwOqpK6RBpFfoMH/gl/7rNshNEpOgR6vQ022upl2Q=";
+  };
+
+  build-system = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  dependencies = with python3.pkgs; [
+    i3ipc
+  ];
+
+  meta = {
+    description = "I3/sway script to toggle between last windows";
+    homepage = "https://github.com/olivierlemoal/i3-swap-focus";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sandptel ];
+    platforms = lib.platforms.linux;
+    mainProgram = "i3-swap-focus";
+  };
+}
