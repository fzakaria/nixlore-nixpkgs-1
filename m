From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.listparser: init at 0.20
Date: Mon, 24 Jun 2024 14:49:08 +0000
Message-ID: <322192.patch.7fe5b6c0a7a9@nixpkgs.nixlore.dev>
In-Reply-To: <322192@nixpkgs.nixlore.dev>
References: <322192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322192/commits/7fe5b6c0a7a9aed99f3f670512149e471bc7b343
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this package was previously available via `gnome-feeds.passthru.listparser`
but was removed when no longer needed by gnome-feeds.
---
 .../python-modules/listparser/default.nix     | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/listparser/default.nix

diff --git a/pkgs/development/python-modules/listparser/default.nix b/pkgs/development/python-modules/listparser/default.nix
new file mode 100644
index 000000000000..0b99f4f3f74d
--- /dev/null
+++ b/pkgs/development/python-modules/listparser/default.nix
@@ -0,0 +1,55 @@
+{
+  fetchFromGitHub,
+  lib,
+  lxml,
+  nix-update-script,
+  poetry-core,
+  pypaBuildHook,
+  pypaInstallHook,
+  pytestCheckHook,
+  requests,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "listparser";
+  version = "0.20";
+
+  src = fetchFromGitHub {
+    owner = "kurtmckee";
+    repo = "listparser";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-eg9TrjDgvHsYt/0JQ7MK/uGc3KK3uGr3jRxzG0FlySg=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+    pypaBuildHook
+    pypaInstallHook
+  ];
+
+  propagatedBuildInputs = [
+    requests
+    lxml
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "listparser"
+  ];
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Parse OPML subscription lists in Python";
+    homepage = "https://github.com/kurtmckee/listparser";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.colinsane ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3067e18baed0..77b5c44492ce 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6943,6 +6943,8 @@ self: super: with self; {
     python3 = python;
   });
 
+  listparser = toPythonModule (callPackage ../development/python-modules/listparser { });
+
   lit = callPackage ../development/python-modules/lit { };
 
   litellm = callPackage ../development/python-modules/litellm { };
