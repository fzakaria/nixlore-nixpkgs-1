From: "melvyn" <melvyn2@dnsense.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] seahub: 10.0.1 -> 11.0.12
Date: Mon, 10 Jun 2024 07:50:16 +0000
Message-ID: <318727.patch.90e07d3e559b@nixpkgs.nixlore.dev>
In-Reply-To: <318727@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727/commits/90e07d3e559b80434d0875ce6f0474393f58bdad
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/seahub/default.nix             | 92 -------------------
 pkgs/by-name/se/seahub/package.nix            | 88 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 88 insertions(+), 94 deletions(-)
 delete mode 100644 pkgs/applications/networking/seahub/default.nix
 create mode 100644 pkgs/by-name/se/seahub/package.nix

diff --git a/pkgs/applications/networking/seahub/default.nix b/pkgs/applications/networking/seahub/default.nix
deleted file mode 100644
index 604ba4772710..000000000000
--- a/pkgs/applications/networking/seahub/default.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{ lib
-, fetchFromGitHub
-, fetchpatch
-, python3
-, makeWrapper
-, nixosTests
-}:
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-      django = super.django_3;
-    };
-  };
-in
-python.pkgs.buildPythonApplication rec {
-  pname = "seahub";
-  version = "10.0.1";
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "haiwen";
-    repo = "seahub";
-    rev = "e8c02236c0eaca6dde009872745f089da4b77e6e"; # using a fixed revision because upstream may re-tag releases :/
-    sha256 = "sha256-7JXWKEFqCsC+ZByhvyP8AmDpajT3hpgyYDNUqc3wXyg=";
-  };
-
-  patches = [
-    (fetchpatch {
-      # PIL update fix
-      url = "https://patch-diff.githubusercontent.com/raw/haiwen/seahub/pull/5570.patch";
-      sha256 = "sha256-7V2aRlacJ7Qhdi9k4Bs+t/Emx+EAM/NNCI+K40bMwLA=";
-    })
-  ];
-
-  dontBuild = true;
-
-  doCheck = false; # disabled because it requires a ccnet environment
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-
-  propagatedBuildInputs = with python.pkgs; [
-    django
-    future
-    django-compressor
-    django-statici18n
-    django-webpack-loader
-    django-simple-captcha
-    django-picklefield
-    django-formtools
-    mysqlclient
-    pillow
-    python-dateutil
-    djangorestframework
-    openpyxl
-    requests
-    requests-oauthlib
-    chardet
-    pyjwt
-    pycryptodome
-    qrcode
-    pysearpc
-    seaserv
-    gunicorn
-    markdown
-    bleach
-  ];
-
-  installPhase = ''
-    cp -dr --no-preserve='ownership' . $out/
-    wrapProgram $out/manage.py \
-      --prefix PYTHONPATH : "$PYTHONPATH:$out/thirdpart:"
-  '';
-
-  passthru = {
-    inherit python;
-    pythonPath = python.pkgs.makePythonPath propagatedBuildInputs;
-    tests = {
-      inherit (nixosTests) seafile;
-    };
-  };
-
-  meta = with lib; {
-    description = "Web end of seafile server";
-    homepage = "https://github.com/haiwen/seahub";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ greizgh schmittlauch ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/se/seahub/package.nix b/pkgs/by-name/se/seahub/package.nix
new file mode 100644
index 000000000000..be69d643abb1
--- /dev/null
+++ b/pkgs/by-name/se/seahub/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  makeWrapper,
+  nixosTests,
+  seafile-server,
+}:
+python3.pkgs.buildPythonApplication rec {
+  pname = "seahub";
+  version = "11.0.12";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "haiwen";
+    repo = "seahub";
+    rev = "d998361dd890cac3f6d6ebec3af47a589e0332bc"; # using a fixed revision because upstream may re-tag releases :/
+    hash = "sha256-n56sRZ9TVb37JA0+12ZoF2Mt7dADjaYk7V0PmdBY0EU=";
+  };
+
+  dontBuild = true;
+
+  doCheck = false; # disabled because it requires a ccnet environment
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    django
+    future
+    django-compressor
+    django-statici18n
+    django-webpack-loader
+    django-simple-captcha
+    django-picklefield
+    django-formtools
+    djangosaml2
+    mysqlclient
+    pillow
+    python-dateutil
+    djangorestframework
+    openpyxl
+    requests
+    requests-oauthlib
+    chardet
+    pyjwt
+    pycryptodome
+    pyopenssl
+    python-ldap
+    qrcode
+    pysearpc
+    gunicorn
+    markdown
+    bleach
+
+    (seafile-server.override { inherit python3; })
+  ];
+
+  postPatch = ''
+    substituteInPlace seahub/settings.py --replace-fail "SEAFILE_VERSION = '6.3.3'" "SEAFILE_VERSION = '${version}'"
+  '';
+
+  installPhase = ''
+    cp -dr --no-preserve='ownership' . $out/
+    wrapProgram $out/manage.py \
+      --prefix PYTHONPATH : "$PYTHONPATH:$out/thirdpart:"
+  '';
+
+  passthru = {
+    inherit python3;
+    pythonPath = "${python3.pkgs.makePythonPath propagatedBuildInputs}:${seafile-server}/${python3.sitePackages}";
+    tests = {
+      inherit (nixosTests) seafile;
+    };
+    inherit seafile-server;
+  };
+
+  meta = with lib; {
+    description = "Web end of seafile server";
+    homepage = "https://github.com/haiwen/seahub";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      greizgh
+      schmittlauch
+      melvyn2
+    ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d639820fd492..021b4c9e3abf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32654,8 +32654,6 @@ with pkgs;
 
   seafile-client = libsForQt5.callPackage ../applications/networking/seafile-client { };
 
-  seahub = callPackage ../applications/networking/seahub { };
-
   seatd = callPackage ../applications/misc/seatd { };
 
   secrets-extractor = callPackage ../tools/security/secrets-extractor { };
