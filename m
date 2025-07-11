From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rss2email: modernize, move to pkgs/by-name
Date: Fri, 11 Jul 2025 23:43:28 +0000
Message-ID: <424463.patch.e982a42e483c@nixpkgs.nixlore.dev>
In-Reply-To: <424463@nixpkgs.nixlore.dev>
References: <424463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424463/commits/e982a42e483ca2d561142ce5c63057b3186188ed
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../feedreaders/rss2email/default.nix         | 73 -----------------
 pkgs/by-name/rs/rss2email/package.nix         | 82 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 82 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/applications/networking/feedreaders/rss2email/default.nix
 create mode 100644 pkgs/by-name/rs/rss2email/package.nix

diff --git a/pkgs/applications/networking/feedreaders/rss2email/default.nix b/pkgs/applications/networking/feedreaders/rss2email/default.nix
deleted file mode 100644
index c13135dbb31b..000000000000
--- a/pkgs/applications/networking/feedreaders/rss2email/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  pythonPackages,
-  fetchPypi,
-  fetchpatch2,
-  nixosTests,
-}:
-
-with pythonPackages;
-
-buildPythonApplication rec {
-  pname = "rss2email";
-  version = "3.14";
-  format = "setuptools";
-
-  propagatedBuildInputs = [
-    feedparser
-    html2text
-  ];
-  nativeCheckInputs = [ beautifulsoup4 ];
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-RwORS2PHquxBZLNKqCJtR5XX4SHqPCb/Fn+Y68dfI/g=";
-  };
-
-  patches = [
-    (fetchpatch2 {
-      name = "html2text-2024.2.25-compat.patch";
-      url = "https://github.com/rss2email/rss2email/commit/b5c0e78006c2db6929b5ff50e8529de58a00412a.patch";
-      hash = "sha256-edmsi3I0acx5iF9xoAS9deSexqW2UtWZR/L7CgeZs/M=";
-    })
-  ];
-
-  outputs = [
-    "out"
-    "man"
-    "doc"
-  ];
-
-  postPatch = ''
-    # sendmail executable is called from PATH instead of sbin by default
-    sed -e 's|/usr/sbin/sendmail|sendmail|' \
-        -i rss2email/config.py
-  '';
-
-  postInstall = ''
-    install -Dm 644 r2e.1 $man/share/man/man1/r2e.1
-    # an alias for better finding the manpage
-    ln -s -T r2e.1 $man/share/man/man1/rss2email.1
-
-    # copy documentation
-    mkdir -p $doc/share/doc/rss2email
-    cp AUTHORS COPYING CHANGELOG README.rst $doc/share/doc/rss2email/
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-    env PATH=$out/bin:$PATH python ./test/test.py
-    runHook postCheck
-  '';
-
-  meta = with lib; {
-    description = "Tool that converts RSS/Atom newsfeeds to email";
-    homepage = "https://pypi.python.org/pypi/rss2email";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ ekleog ];
-    mainProgram = "r2e";
-  };
-  passthru.tests = {
-    smoke-test = nixosTests.rss2email;
-  };
-}
diff --git a/pkgs/by-name/rs/rss2email/package.nix b/pkgs/by-name/rs/rss2email/package.nix
new file mode 100644
index 000000000000..143a3a9edc56
--- /dev/null
+++ b/pkgs/by-name/rs/rss2email/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  fetchpatch2,
+  nixosTests,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "rss2email";
+  version = "3.14";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-RwORS2PHquxBZLNKqCJtR5XX4SHqPCb/Fn+Y68dfI/g=";
+  };
+
+  patches = [
+    (fetchpatch2 {
+      name = "html2text-2024.2.25-compat.patch";
+      url = "https://github.com/rss2email/rss2email/commit/b5c0e78006c2db6929b5ff50e8529de58a00412a.patch";
+      hash = "sha256-edmsi3I0acx5iF9xoAS9deSexqW2UtWZR/L7CgeZs/M=";
+    })
+    (fetchpatch2 {
+      name = "use-poetry-core.patch";
+      url = "https://github.com/rss2email/rss2email/commit/183a17aefe4eb66f898cf088519b1e845559f2bd.patch";
+      hash = "sha256-SoWahlOJ7KkaHMwOrKIBgwEz8zJQrSXVD1w2wiV1phE=";
+    })
+  ];
+
+  outputs = [
+    "out"
+    "man"
+    "doc"
+  ];
+
+  postPatch = ''
+    # sendmail executable is called from PATH instead of sbin by default
+    substituteInPlace  rss2email/config.py \
+      --replace-fail '/usr/sbin/sendmail' 'sendmail'
+  '';
+
+  build-system = with python3Packages; [
+    poetry-core
+  ];
+
+  dependencies = with python3Packages; [
+    feedparser
+    html2text
+  ];
+
+  postInstall = ''
+    install -Dm 644 r2e.1 $man/share/man/man1/r2e.1
+    # an alias for better finding the manpage
+    ln -s -T r2e.1 $man/share/man/man1/rss2email.1
+
+    # copy documentation
+    mkdir -p $doc/share/doc/rss2email
+    cp AUTHORS COPYING CHANGELOG README.rst $doc/share/doc/rss2email/
+  '';
+
+  nativeCheckInputs = [
+    python3Packages.unittestCheckHook
+  ];
+
+  unittestFlagsArray = [
+    "-s"
+    "test"
+  ];
+
+  meta = with lib; {
+    description = "Tool that converts RSS/Atom newsfeeds to email";
+    homepage = "https://pypi.python.org/pypi/rss2email";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ ekleog ];
+    mainProgram = "r2e";
+  };
+  passthru.tests = {
+    smoke-test = nixosTests.rss2email;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 286e790df8e3..f714de902e8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4278,10 +4278,6 @@ with pkgs;
 
   rsibreak = libsForQt5.callPackage ../applications/misc/rsibreak { };
 
-  rss2email = callPackage ../applications/networking/feedreaders/rss2email {
-    pythonPackages = python3Packages;
-  };
-
   rucio = callPackage ../by-name/ru/rucio/package.nix {
     # Pinned to python 3.12 while python313Packages.future does not evaluate and
     # until https://github.com/CZ-NIC/pyoidc/issues/649 is resolved
