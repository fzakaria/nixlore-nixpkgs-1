From: "Benjamin Kaylor" <blkaylor22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] razer-cli: init at 2.2.1
Date: Tue, 15 Oct 2024 16:20:08 +0000
Message-ID: <348822.patch.5ab633dbe618@nixpkgs.nixlore.dev>
In-Reply-To: <348822@nixpkgs.nixlore.dev>
References: <348822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348822/commits/5ab633dbe618f41e363e4b40bf832186668e00a0
X-GitHub-Login: KaylorBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/razer-cli/package.nix | 43 +++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ra/razer-cli/package.nix

diff --git a/pkgs/by-name/ra/razer-cli/package.nix b/pkgs/by-name/ra/razer-cli/package.nix
new file mode 100644
index 000000000000..37bf5eedb65c
--- /dev/null
+++ b/pkgs/by-name/ra/razer-cli/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  xrdb,
+}:
+
+# requires openrazer-daemon to be running on the system
+# on NixOS hardware.openrazer.enable or pkgs.openrazer-daemon
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "razer-cli";
+  version = "2.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "lolei";
+    repo = "razer-cli";
+    rev = "v${version}";
+    hash = "sha256-p/RcBpkvtqYQ3Ekt0pLvKyi1Vv93oHDd7hqSTu/5CSw=";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+  ];
+
+  dependencies = [
+    python3.pkgs.openrazer
+  ];
+
+  buildInputs = [
+    xrdb
+  ];
+
+  meta = {
+    homepage = "https://github.com/LoLei/razer-cli";
+    description = "Command line interface for controlling Razer devices on Linux";
+    mainProgram = "razer-cli";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.kaylorben ];
+    platforms = lib.platforms.linux;
+  };
+}
