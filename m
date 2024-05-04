From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicale: 3.1.9 -> 3.2.0
Date: Sat, 04 May 2024 19:28:51 +0000
Message-ID: <309094.patch.149c810dcf86@nixpkgs.nixlore.dev>
In-Reply-To: <309094@nixpkgs.nixlore.dev>
References: <309094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309094/commits/149c810dcf8678a5c2f87ba44bd77793fb18adbb
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicale/package.nix | 54 ++++++++++++++++++++++++++++
 pkgs/servers/radicale/3.x.nix        | 53 ---------------------------
 pkgs/top-level/all-packages.nix      |  4 +--
 3 files changed, 55 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/ra/radicale/package.nix
 delete mode 100644 pkgs/servers/radicale/3.x.nix

diff --git a/pkgs/by-name/ra/radicale/package.nix b/pkgs/by-name/ra/radicale/package.nix
new file mode 100644
index 000000000000..d3637df36b07
--- /dev/null
+++ b/pkgs/by-name/ra/radicale/package.nix
@@ -0,0 +1,54 @@
+{ lib
+, python3
+, fetchFromGitHub
+, nixosTests
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "radicale";
+  version = "3.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Kozea";
+    repo = "Radicale";
+    rev = "v${version}";
+    hash = "sha256-RxC8VOfdTXJZiAroDHTKjJqGWu65Z5uyb4WK1LOqubQ=";
+  };
+
+  postPatch = ''
+    sed -i '/addopts/d' setup.cfg
+  '';
+
+  nativeBuildInputs = with python3.pkgs; [
+    setuptools
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    defusedxml
+    passlib
+    vobject
+    pika
+    python-dateutil
+    pytz # https://github.com/Kozea/Radicale/issues/816
+  ] ++ passlib.optional-dependencies.bcrypt;
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytest7CheckHook
+    waitress
+  ];
+
+  passthru.tests = {
+    inherit (nixosTests) radicale;
+  };
+
+  meta = with lib; {
+    homepage = "https://radicale.org/v3.html";
+    changelog = "https://github.com/Kozea/Radicale/blob/${src.rev}/CHANGELOG.md";
+    description = "CalDAV and CardDAV server";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dotlambda erictapen ];
+  };
+}
diff --git a/pkgs/servers/radicale/3.x.nix b/pkgs/servers/radicale/3.x.nix
deleted file mode 100644
index c9523233379e..000000000000
--- a/pkgs/servers/radicale/3.x.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{ lib
-, python3
-, fetchFromGitHub
-, nixosTests
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "radicale";
-  version = "3.1.9";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Kozea";
-    repo = "Radicale";
-    rev = "v${version}";
-    hash = "sha256-i4NQ1+ltRE0g8AoyGKKVcgZgSmLeppnobu6bf2+XmWY=";
-  };
-
-  postPatch = ''
-    sed -i '/addopts/d' setup.cfg
-  '';
-
-  nativeBuildInputs = with python3.pkgs; [
-    setuptools
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    defusedxml
-    passlib
-    vobject
-    python-dateutil
-    pytz # https://github.com/Kozea/Radicale/issues/816
-  ] ++ passlib.optional-dependencies.bcrypt;
-
-  __darwinAllowLocalNetworking = true;
-
-  nativeCheckInputs = with python3.pkgs; [
-    pytest7CheckHook
-    waitress
-  ];
-
-  passthru.tests = {
-    inherit (nixosTests) radicale;
-  };
-
-  meta = with lib; {
-    homepage = "https://radicale.org/v3.html";
-    changelog = "https://github.com/Kozea/Radicale/blob/${src.rev}/CHANGELOG.md";
-    description = "CalDAV and CardDAV server";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ dotlambda erictapen ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39a3dcd715e3..d5f37d82e0fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26584,9 +26584,7 @@ with pkgs;
   };
 
   radicale2 = callPackage ../servers/radicale/2.x.nix { };
-  radicale3 = callPackage ../servers/radicale/3.x.nix { };
-
-  radicale = radicale3;
+  radicale3 = radicale;
 
   qcal = callPackage ../tools/networking/qcal/default.nix { };
 
