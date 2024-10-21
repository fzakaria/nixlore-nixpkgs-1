From: "Lutz Berger" <lutz.berger@airbus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] florist: init at 24.2
Date: Mon, 21 Oct 2024 08:58:16 +0000
Message-ID: <350193.patch.bdef0396f569@nixpkgs.nixlore.dev>
In-Reply-To: <350193@nixpkgs.nixlore.dev>
References: <350193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350193/commits/bdef0396f569727e127977acc56b9fd5c6eb3832
X-GitHub-Login: lutzberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/florist/package.nix | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/fl/florist/package.nix

diff --git a/pkgs/by-name/fl/florist/package.nix b/pkgs/by-name/fl/florist/package.nix
new file mode 100644
index 000000000000..b04148b63da7
--- /dev/null
+++ b/pkgs/by-name/fl/florist/package.nix
@@ -0,0 +1,34 @@
+{
+  stdenv,
+  gnat13,
+  gnat13Packages,
+  fetchFromGitHub,
+  lib,
+}:
+
+stdenv.mkDerivation rec {
+  name = "florist";
+  version = "24.2";
+
+  src = fetchFromGitHub {
+    owner = "adacore";
+    repo = "florist";
+    rev = "refs/heads/${version}";
+    hash = "sha256-EFGmcQfWpxEWfsAoQrHegTlizl6siE8obKx+fCpVwUQ=";
+  };
+
+  configureFlags = [ "--enable-shared" ];
+
+  nativeBuildInputs = [
+    gnat13
+    gnat13Packages.gprbuild
+  ];
+
+  meta = {
+    description = "Posix Ada Bindings";
+    homepage = "https://github.com/adacore/florist";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lutzberger ];
+    platforms = lib.platforms.linux;
+  };
+}
