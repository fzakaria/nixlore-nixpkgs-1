From: "blackzeshi" <105582686+zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] fixes
Date: Wed, 12 Feb 2025 13:48:01 +0000
Message-ID: <381460.patch.138cb1988e0e@nixpkgs.nixlore.dev>
In-Reply-To: <381460@nixpkgs.nixlore.dev>
References: <381460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381460/commits/138cb1988e0ee321422109d61ac601c9c3b1ce74
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/posting/default.nix        | 94 +++++++++----------
 1 file changed, 46 insertions(+), 48 deletions(-)

diff --git a/pkgs/development/python-modules/posting/default.nix b/pkgs/development/python-modules/posting/default.nix
index abe54002cea5..bc3ad1f35c28 100644
--- a/pkgs/development/python-modules/posting/default.nix
+++ b/pkgs/development/python-modules/posting/default.nix
@@ -11,9 +11,6 @@
   typing-extensions,
   linkify-it-py,
   httpx,
-  textual-2_1_2,
-  textual-autocomplete,
-  openapi-pydantic,
   click,
   xdg-base-dirs,
   click-default-group,
@@ -24,7 +21,8 @@
   watchfiles,
   toml,
   typer,
-}: let
+}:
+let
   openapi-pydantic = buildPythonPackage rec {
     pname = "openapi_pydantic";
     version = "0.5.0";
@@ -85,48 +83,48 @@
     ];
   };
 in
-  buildPythonPackage rec {
-    pname = "posting";
-    version = "2.5.4";
-
-    src = fetchFromGitHub {
-      owner = "darrenburns";
-      repo = "posting";
-      rev = version;
-      sha256 = "sha256-6nFQSGCdmR4qZuleiY0xh76WgBIjs9OZtfpc16b4iws=";
-    };
-
-    nativeBuildInputs = [
-      hatchling
-    ];
-
-    propagatedBuildInputs = [
-      httpx
-      textual-2_1_2
-      textual-autocomplete
-      openapi-pydantic
-      click
-      xdg-base-dirs
-      click-default-group
-      pyperclip
-      pyyaml
-      pydantic-settings
-      python-dotenv
-      watchfiles
-      rich
-      toml
-      pydantic
-      typer
-    ];
+buildPythonPackage rec {
+  pname = "posting";
+  version = "2.5.4";
+
+  src = fetchFromGitHub {
+    owner = "darrenburns";
+    repo = "posting";
+    rev = version;
+    sha256 = "sha256-6nFQSGCdmR4qZuleiY0xh76WgBIjs9OZtfpc16b4iws=";
+  };
 
-    pyproject = true;
-    doCheck = true;
-    pythonImportsCheck = ["posting"];
-
-    meta = {
-      description = "Command-line HTTP client";
-      homepage = "https://github.com/darrenburns/posting";
-      license = lib.licenses.mit;
-      maintainers = [ lib.maintainers.blackzeshi ];
-    };
-  }
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  propagatedBuildInputs = [
+    httpx
+    textual-2_1_2
+    textual-autocomplete
+    openapi-pydantic
+    click
+    xdg-base-dirs
+    click-default-group
+    pyperclip
+    pyyaml
+    pydantic-settings
+    python-dotenv
+    watchfiles
+    rich
+    toml
+    pydantic
+    typer
+  ];
+
+  pyproject = true;
+  doCheck = true;
+  pythonImportsCheck = [ "posting" ];
+
+  meta = {
+    description = "Command-line HTTP client";
+    homepage = "https://github.com/darrenburns/posting";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.blackzeshi ];
+  };
+}
