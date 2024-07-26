From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.yt-dlp-dearrow: init at 2023.01.01
Date: Fri, 26 Jul 2024 03:07:22 +0000
Message-ID: <330058.patch.0a23f138457e@nixpkgs.nixlore.dev>
In-Reply-To: <330058@nixpkgs.nixlore.dev>
References: <330058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330058/commits/0a23f138457e001a044d655740d576febc1ceaf4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/yt-dlp-dearrow/default.nix | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/yt-dlp-dearrow/default.nix

diff --git a/pkgs/development/python-modules/yt-dlp-dearrow/default.nix b/pkgs/development/python-modules/yt-dlp-dearrow/default.nix
new file mode 100644
index 000000000000..ae182ce79a47
--- /dev/null
+++ b/pkgs/development/python-modules/yt-dlp-dearrow/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage {
+  pname = "yt-dlp-dearrow";
+  version = "2023.01.01-unstable-2024-01-13"; # setup.cfg
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "QuantumWarpCode";
+    repo = "yt-dlp-dearrow";
+    rev = "2e46eca7b2242d8c9765bf2d12f92270b694be64"; # no tags
+    hash = "sha256-Ubi1kn/1FqkuwnxToBuSsAfCYWiNCTl/EUD8eeG3MSY=";
+  };
+
+  build-system = [ setuptools ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [ "yt_dlp_plugins" ];
+
+  meta = {
+    description = "Post-processor plugin to use DeArrow video titles in YT-DLP";
+    homepage = "https://github.com/QuantumWarpCode/yt-dlp-dearrow";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7c5ac7cbb3fc..00a42d0f99c5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17638,6 +17638,8 @@ self: super: with self; {
     rtmpSupport = false;
   };
 
+  yt-dlp-dearrow = callPackage ../development/python-modules/yt-dlp-dearrow { };
+
   youtube-search = callPackage ../development/python-modules/youtube-search { };
 
   youtube-search-python = callPackage ../development/python-modules/youtube-search-python { };
