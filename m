From: "Hendrik Sokolowski" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python-modules.ghome-foyer-api: init at 1.1.1
Date: Mon, 10 Feb 2025 02:09:14 +0000
Message-ID: <380790.patch.2b836aaef12e@nixpkgs.nixlore.dev>
In-Reply-To: <380790@nixpkgs.nixlore.dev>
References: <380790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380790/commits/2b836aaef12e096fbc9b058ee856aa807dbe5328
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ghome-foyer-api/default.nix               | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/ghome-foyer-api/default.nix

diff --git a/pkgs/development/python-modules/ghome-foyer-api/default.nix b/pkgs/development/python-modules/ghome-foyer-api/default.nix
new file mode 100644
index 000000000000..d208b52d850b
--- /dev/null
+++ b/pkgs/development/python-modules/ghome-foyer-api/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  grpcio,
+  hatchling,
+  hatch-vcs,
+  protobuf,
+}:
+
+buildPythonPackage rec {
+  pname = "ghome-foyer-api";
+  version = "1.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "KapJI";
+    repo = "ghome-foyer-api";
+    tag = "v${version}";
+    hash = "sha256-sup+j9GFGTR+HimpkpvvAqtgYWtJt2qCPZzLvMG8hzI=";
+  };
+
+  buildInputs = [
+    hatchling
+    hatch-vcs
+  ];
+
+  propagatedBuildInputs = [
+    grpcio
+    protobuf
+  ];
+
+  meta = {
+    description = "Generated Python protobuf stubs for Google Home internal API";
+    homepage = "https://github.com/KapJI/ghome-foyer-api";
+    changelog = "https://github.com/KapJI/ghome-foyer-api/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      hensoko
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 84f44003ad7a..3dec7ef17e60 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5291,6 +5291,8 @@ self: super: with self; {
 
   ghdiff = callPackage ../development/python-modules/ghdiff { };
 
+  ghome-foyer-api = callPackage ../development/python-modules/ghome-foyer-api { };
+
   ghp-import = callPackage ../development/python-modules/ghp-import { };
 
   ghrepo-stats = callPackage ../development/python-modules/ghrepo-stats { };
