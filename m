From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pter: init at 3.20.1
Date: Tue, 24 Jun 2025 12:18:47 +0000
Message-ID: <419544.patch.2bd18f759fef@nixpkgs.nixlore.dev>
In-Reply-To: <419544@nixpkgs.nixlore.dev>
References: <419544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419544/commits/2bd18f759fef286579f47784a63408e0b41dcfef
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pt/pter/package.nix | 62 ++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/pt/pter/package.nix

diff --git a/pkgs/by-name/pt/pter/package.nix b/pkgs/by-name/pt/pter/package.nix
new file mode 100644
index 000000000000..b12c2d94dcce
--- /dev/null
+++ b/pkgs/by-name/pt/pter/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  python311Packages,
+  python3Packages,
+  qt5,
+  withQt ? false,
+}:
+let
+  # Use python311Packages on Darwin due to ncurses being disabled in newer versions
+  pythonPkgs = if stdenv.isDarwin then python311Packages else python3Packages;
+in
+pythonPkgs.buildPythonApplication rec {
+  pname = "pter";
+  version = "3.20.1";
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "vonshednob";
+    repo = "pter";
+    tag = "v${version}";
+    hash = "sha256-1TJ3MembAMB3sewlZE0G8vI8HFrSjEIdIKq5J51P40g=";
+  };
+
+  build-system = with pythonPkgs; [
+    docutils
+    setuptools
+  ];
+
+  nativeBuildInputs = lib.optionals withQt [ qt5.wrapQtAppsHook ];
+
+  dependencies =
+    with pythonPkgs;
+    [
+      cursedspace
+      pytodotxt
+    ]
+    ++ lib.optionals withQt [ pyqt5 ];
+
+  nativeCheckInputs = [ pythonPkgs.unittestCheckHook ];
+
+  unittestFlagsArray = [
+    "-s"
+    "tests"
+  ];
+
+  dontWrapQtApps = true;
+
+  preFixup = lib.optionalString withQt ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  meta = {
+    description = "Manage your todo.txt in a commandline user interface";
+    homepage = "https://vonshednob.cc/pter/";
+    license = lib.licenses.mit;
+    mainProgram = if withQt then "qpter" else "pter";
+    maintainers = [ lib.maintainers.amadejkastelic ];
+  };
+}
