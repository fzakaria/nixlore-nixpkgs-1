From: "claes" <claes@holmerson.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sc: Init at 2024-08-15
Date: Wed, 28 Aug 2024 17:36:40 +0000
Message-ID: <337985.patch.216ca848c791@nixpkgs.nixlore.dev>
In-Reply-To: <337985@nixpkgs.nixlore.dev>
References: <337985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337985/commits/216ca848c79183d297837560a587518a97c0a3bd
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sc/package.nix | 47 ++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/sc/sc/package.nix

diff --git a/pkgs/by-name/sc/sc/package.nix b/pkgs/by-name/sc/sc/package.nix
new file mode 100644
index 000000000000..a1b9a59dec5b
--- /dev/null
+++ b/pkgs/by-name/sc/sc/package.nix
@@ -0,0 +1,47 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  ncurses,
+  bison,
+  lib,
+}:
+stdenv.mkDerivation {
+  pname = "sc";
+  version = "2024-08-15";
+
+  src = fetchFromGitHub {
+    repo = "sc";
+    owner = "n-t-roff";
+    rev = "e029bc0fb5fa29da1fd23b04fa2a97039a96d2ba";
+    hash = "sha256-JQY+ixHL+TpP4YRpgB9GP4jO5+PBMS/v5Ad3Ux0+yuQ=";
+  };
+
+  buildInputs = [ ncurses ];
+
+  nativeBuildInputs = [ bison ];
+
+  installFlags = [ "prefix=$(out)" ];
+
+  # Non-standard configure script
+  configurePhase = "./configure";
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  meta = {
+    description = "Curses-based spreadsheet calculator.";
+
+    longDescription = ''
+      This is a fork of the old sc-7.16 application with attention paid to
+      reduced compiler warnings, bugfixes, and functionality improvements
+      (e.g. mouse suport, configurability via .scrc).
+      See CHANGES-git or README.md for a full list of changes.
+    '';
+
+    homepage = "https://github.com/n-t-roff/sc";
+    license = lib.licenses.unlicense;
+    maintainers = [ lib.maintainers.claes ];
+  };
+}
