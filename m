From: "nerdbude" <post@nerbude.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] Add 0x17 to the maintainer list
Date: Tue, 24 Jun 2025 08:38:17 +0000
Message-ID: <419494.patch.63f308338109@nixpkgs.nixlore.dev>
In-Reply-To: <419494@nixpkgs.nixlore.dev>
References: <419494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419494/commits/63f3083381097c4f1693179179a9b18983908504
X-GitHub-Login: nerdbude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  | 11 ++++++++++
 pkgs/by-name/ds/dsym/default.nix | 35 ++++++++++++++++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ds/dsym/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bbfa91c4d222..155905edd383 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -96,7 +96,18 @@
     github = "0x120581f";
     githubId = 130835755;
   };
+<<<<<<< HEAD
   _0x3f = {
+=======
+  _0x17 = {
+    email = "nixpkgs@nerdbude.com";
+    matrix = "@0x17:kyb3r.space";
+    name = "0x17";
+    github = "nerdbude";
+    githubId = 55981615;
+  };
+ _0x3f = {
+>>>>>>> 926ca8ab1b58 (Add 0x17 to the maintainer list)
     name = "0x3f";
     github = "0x3fiona";
     githubId = 178507884;
diff --git a/pkgs/by-name/ds/dsym/default.nix b/pkgs/by-name/ds/dsym/default.nix
new file mode 100644
index 000000000000..0f53227d1fab
--- /dev/null
+++ b/pkgs/by-name/ds/dsym/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "dsym";
+  version = "1.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nerdbude";
+    repo = "dsym";
+    rev = version;
+    hash = "sha256-rJHW0/odcav/3H7REBhMqKlORpsFdWJdO5pzowFhbDY=";
+  };
+
+  build-system = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  pythonImportsCheck = [
+    "dsym"
+  ];
+
+  meta = {
+    description = "Manage your dotfiles";
+    homepage = "https://github.com/nerdbude/dsym";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ 0x17 ];
+    mainProgram = "dsym";
+  };
+}
