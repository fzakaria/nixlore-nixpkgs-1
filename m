From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silver-platter: 0.5.20 -> 0.5.46
Date: Sat, 01 Mar 2025 00:52:27 +0000
Message-ID: <385957.patch.d1ab2b9b3734@nixpkgs.nixlore.dev>
In-Reply-To: <385957@nixpkgs.nixlore.dev>
References: <385957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385957/commits/d1ab2b9b3734b19da6c95a021b895b7c9dfdff80
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../silver-platter/default.nix                | 37 +++++++++++--------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/version-management/silver-platter/default.nix b/pkgs/applications/version-management/silver-platter/default.nix
index 8c585b7e6f8e..25582bd4febd 100644
--- a/pkgs/applications/version-management/silver-platter/default.nix
+++ b/pkgs/applications/version-management/silver-platter/default.nix
@@ -1,7 +1,7 @@
 {
-  buildPythonApplication,
   lib,
   stdenv,
+  buildPythonApplication,
   fetchFromGitHub,
   pkg-config,
   setuptools,
@@ -20,47 +20,52 @@
 
 buildPythonApplication rec {
   pname = "silver-platter";
-  version = "0.5.20";
+  version = "0.5.46";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jelmer";
     repo = "silver-platter";
-    rev = version;
-    hash = "sha256-k+C4jrC4FO/yy9Eb6x4lv1zyyp/eGkpMcDqZ0KoxfBs=";
+    tag = "v${version}";
+    hash = "sha256-mLph+S86BXjD/Cuu0VR65Hoic8Dr/cIWhy/8MnxB/ik=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
     name = "${pname}-${version}";
-    hash = "sha256-hZQfzaLvHSN/hGR5vn+/2TRH6GwDTTp+UcnePXY7JlM=";
+    hash = "sha256-l5IMe+EXoSF4w5ubXJ8kUZvpbX5CX1nkOKIvTL0lMKY=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools-rust
     setuptools
-    breezy
-    dulwich
-    jinja2
-    pyyaml
-    ruamel-yaml
   ];
+
   nativeBuildInputs = [
-    setuptools-rust
     rustPlatform.cargoSetupHook
     cargo
     rustc
   ] ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
+
   buildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [ openssl ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
+  dependencies = [
+    breezy
+    dulwich
+    jinja2
+    pyyaml
+    ruamel-yaml
+  ];
+
   pythonImportsCheck = [ "silver_platter" ];
 
-  meta = with lib; {
+  meta = {
     description = "Automate the creation of merge proposals for scriptable changes";
     homepage = "https://jelmer.uk/code/silver-platter";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ lukegb ];
-    mainProgram = "svp";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ lukegb ];
+    mainProgram = "debian-svp";
   };
 }
