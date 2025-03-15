From: "e1mo" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix.plugins.dbvat: init at 1.1.0
Date: Sat, 15 Mar 2025 21:53:51 +0000
Message-ID: <390230.patch.5b586b92ab5b@nixpkgs.nixlore.dev>
In-Reply-To: <390230@nixpkgs.nixlore.dev>
References: <390230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390230/commits/5b586b92ab5b3d5f3434df441e0f3781bb3a02f4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a88618701341325ff06c3e7b14ec8cdde7d7a2b)
---
 pkgs/by-name/pr/pretix/plugins/dbvat.nix   | 38 ++++++++++++++++++++++
 pkgs/by-name/pr/pretix/plugins/default.nix |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/pr/pretix/plugins/dbvat.nix

diff --git a/pkgs/by-name/pr/pretix/plugins/dbvat.nix b/pkgs/by-name/pr/pretix/plugins/dbvat.nix
new file mode 100644
index 000000000000..740449daf025
--- /dev/null
+++ b/pkgs/by-name/pr/pretix/plugins/dbvat.nix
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
diff --git a/pkgs/by-name/pr/pretix/plugins/default.nix b/pkgs/by-name/pr/pretix/plugins/default.nix
index 5e3b8fa20142..5dfdc7031fa5 100644
--- a/pkgs/by-name/pr/pretix/plugins/default.nix
+++ b/pkgs/by-name/pr/pretix/plugins/default.nix
@@ -4,6 +4,8 @@
 }:
 
 {
+  dbvat = callPackage ./dbvat.nix { };
+
   pages = callPackage ./pages.nix { };
 
   passbook = callPackage ./passbook.nix { };
