From: "e1mo" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix.plugins.dbvat: init at 1.1.0
Date: Sat, 15 Mar 2025 21:14:49 +0000
Message-ID: <390223.patch.6a8861870134@nixpkgs.nixlore.dev>
In-Reply-To: <390223@nixpkgs.nixlore.dev>
References: <390223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390223/commits/6a88618701341325ff06c3e7b14ec8cdde7d7a2b
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/pretix/plugins/dbvat/package.nix       | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/pr/pretix/plugins/dbvat/package.nix

diff --git a/pkgs/by-name/pr/pretix/plugins/dbvat/package.nix b/pkgs/by-name/pr/pretix/plugins/dbvat/package.nix
new file mode 100644
index 000000000000..740449daf025
--- /dev/null
+++ b/pkgs/by-name/pr/pretix/plugins/dbvat/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pretix-plugin-build,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pretix-dbvat";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pretix";
+    repo = "pretix-dbvat";
+    rev = "v${version}";
+    hash = "sha256-yAKqB0G2WyGqGogAxv8fI34gO6Wl/50sY/5rvWYH4Ho=";
+  };
+
+  build-system = [
+    pretix-plugin-build
+    setuptools
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [
+    "pretix_dbvat"
+  ];
+
+  meta = with lib; {
+    description = "Plugin for using Deutsche Bahn (DB) Event Discount (Veranstaltungsrabatt)";
+    homepage = "https://github.com/pretix/pretix-dbvat";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ e1mo ];
+  };
+}
