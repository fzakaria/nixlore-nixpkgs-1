From: "Dominic Delabruere" <ddelabru@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] world-wall-clock: init at 0.1.4
Date: Tue, 23 Apr 2024 03:54:11 +0000
Message-ID: <306171.patch.571a990083b8@nixpkgs.nixlore.dev>
In-Reply-To: <306171@nixpkgs.nixlore.dev>
References: <306171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306171/commits/571a990083b88c0848678afa73f122f25f026f70
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

world-wall-clock is an urwid-based TUI application that provides a
multi-timezone graphical clock in a terminal environment.
---
 pkgs/by-name/wo/world-wall-clock/package.nix | 39 ++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/wo/world-wall-clock/package.nix

diff --git a/pkgs/by-name/wo/world-wall-clock/package.nix b/pkgs/by-name/wo/world-wall-clock/package.nix
new file mode 100644
index 000000000000..a4bd752d2626
--- /dev/null
+++ b/pkgs/by-name/wo/world-wall-clock/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "world-wall-clock";
+  version = "0.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ddelabru";
+    repo = "world-wall-clock";
+    tag = "v${version}";
+    hash = "sha256-OTBYSStCFBrZ8JutrhyyJpi7vRvBAUK0EKTtjvbi13I=";
+  };
+
+  build-system = with python3.pkgs; [ poetry-core ];
+
+  dependencies = with python3.pkgs; [
+    tzdata
+    urwid
+    xdg-base-dirs
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
+
+  pytestFlagsArray = [ "tests/*" ];
+
+  meta = {
+    description = "TUI application that provides a multi-timezone graphical clock in a terminal environment.";
+    homepage = "https://github.com/ddelabru/world-wall-clock";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ddelabru ];
+    mainProgram = "wwclock";
+    platforms = lib.platforms.all;
+  };
+}
