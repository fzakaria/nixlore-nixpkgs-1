From: "Andrei Lapshin" <alapshin@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python313Packages.beancount_2: init at 2.3.6
Date: Mon, 06 Jan 2025 20:10:23 +0000
Message-ID: <371541.patch.5eab8f3decd6@nixpkgs.nixlore.dev>
In-Reply-To: <371541@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541/commits/5eab8f3decd642d86e5a8a799c2a7ae16bf2cd83
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beancount/2.nix            | 70 +++++++++++++++++++
 .../python-modules/beancount/default.nix      | 70 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 72 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/development/python-modules/beancount/2.nix
 delete mode 100644 pkgs/development/python-modules/beancount/default.nix

diff --git a/pkgs/development/python-modules/beancount/2.nix b/pkgs/development/python-modules/beancount/2.nix
new file mode 100644
index 000000000000..0422014ac36f
--- /dev/null
+++ b/pkgs/development/python-modules/beancount/2.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  isPy3k,
+  beautifulsoup4,
+  bottle,
+  chardet,
+  python-dateutil,
+  google-api-python-client,
+  google-auth-oauthlib,
+  lxml,
+  oauth2client,
+  ply,
+  pytest,
+  python-magic,
+  requests,
+}:
+
+buildPythonPackage rec {
+  version = "2.3.6";
+  format = "setuptools";
+  pname = "beancount";
+
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-gB+Tvta1fS4iQ2aIxInVob8fduIQ887RhoB1fmDTR1o=";
+  };
+
+  # Tests require files not included in the PyPI archive.
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    beautifulsoup4
+    bottle
+    chardet
+    python-dateutil
+    google-api-python-client
+    google-auth-oauthlib
+    lxml
+    oauth2client
+    ply
+    python-magic
+    requests
+    # pytest really is a runtime dependency
+    # https://github.com/beancount/beancount/blob/v2/setup.py#L81-L82
+    pytest
+  ];
+
+  # beancount cannot be directly bumped to 3.x
+  # e.g. https://github.com/NixOS/nixpkgs/issues/380197
+  passthru.skipBulkUpdate = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/beancount/beancount";
+    description = "Double-entry bookkeeping computer language";
+    longDescription = ''
+      A double-entry bookkeeping computer language that lets you define
+      financial transaction records in a text file, read them in memory,
+      generate a variety of reports from them, and provides a web interface.
+    '';
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [
+      sharzy
+      polarmutex
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/beancount/default.nix b/pkgs/development/python-modules/beancount/default.nix
deleted file mode 100644
index 0422014ac36f..000000000000
--- a/pkgs/development/python-modules/beancount/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  isPy3k,
-  beautifulsoup4,
-  bottle,
-  chardet,
-  python-dateutil,
-  google-api-python-client,
-  google-auth-oauthlib,
-  lxml,
-  oauth2client,
-  ply,
-  pytest,
-  python-magic,
-  requests,
-}:
-
-buildPythonPackage rec {
-  version = "2.3.6";
-  format = "setuptools";
-  pname = "beancount";
-
-  disabled = !isPy3k;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-gB+Tvta1fS4iQ2aIxInVob8fduIQ887RhoB1fmDTR1o=";
-  };
-
-  # Tests require files not included in the PyPI archive.
-  doCheck = false;
-
-  propagatedBuildInputs = [
-    beautifulsoup4
-    bottle
-    chardet
-    python-dateutil
-    google-api-python-client
-    google-auth-oauthlib
-    lxml
-    oauth2client
-    ply
-    python-magic
-    requests
-    # pytest really is a runtime dependency
-    # https://github.com/beancount/beancount/blob/v2/setup.py#L81-L82
-    pytest
-  ];
-
-  # beancount cannot be directly bumped to 3.x
-  # e.g. https://github.com/NixOS/nixpkgs/issues/380197
-  passthru.skipBulkUpdate = true;
-
-  meta = with lib; {
-    homepage = "https://github.com/beancount/beancount";
-    description = "Double-entry bookkeeping computer language";
-    longDescription = ''
-      A double-entry bookkeeping computer language that lets you define
-      financial transaction records in a text file, read them in memory,
-      generate a variety of reports from them, and provides a web interface.
-    '';
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [
-      sharzy
-      polarmutex
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a6867e25b744..6407c830ebb5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15944,7 +15944,7 @@ with pkgs;
 
   samplv1 = libsForQt5.callPackage ../applications/audio/samplv1 { };
 
-  beancount = with python3.pkgs; toPythonApplication beancount;
+  beancount_2 = with python3.pkgs; toPythonApplication beancount_2;
 
   beancount-black = with python3.pkgs; toPythonApplication beancount-black;
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dddc5a4f5e0a..05e856b4a598 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1587,7 +1587,7 @@ self: super: with self; {
 
   before-after = callPackage ../development/python-modules/before-after { };
 
-  beancount = callPackage ../development/python-modules/beancount { };
+  beancount_2 = callPackage ../development/python-modules/beancount/2.nix { };
 
   beancount-black = callPackage ../development/python-modules/beancount-black { };
 
