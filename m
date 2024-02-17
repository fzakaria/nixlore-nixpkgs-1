From: "nuko" <nuko@shimeji.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nhentai: move to pkgs/by-name
Date: Sat, 17 Feb 2024 01:38:58 +0000
Message-ID: <289418.patch.d7cfbcb37a32@nixpkgs.nixlore.dev>
In-Reply-To: <289418@nixpkgs.nixlore.dev>
References: <289418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289418/commits/d7cfbcb37a3206335e9c0f273434f0b3661cafc2
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nhentai/default.nix | 37 ----------------------
 pkgs/by-name/nh/nhentai/package.nix        | 37 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 --
 3 files changed, 37 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/applications/misc/nhentai/default.nix
 create mode 100644 pkgs/by-name/nh/nhentai/package.nix

diff --git a/pkgs/applications/misc/nhentai/default.nix b/pkgs/applications/misc/nhentai/default.nix
deleted file mode 100644
index e21c98bf58ea..000000000000
--- a/pkgs/applications/misc/nhentai/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib
-, python3Packages
-, fetchFromGitHub
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "nhentai";
-  version = "0.5.3";
-
-  src = fetchFromGitHub {
-    owner = "RicterZ";
-    repo = pname;
-    rev = version;
-    hash = "sha256-SjWIctAyczjYGP4buXQBA/RcrdikMSuSBtfhORNmXMc=";
-  };
-
-  # tests require a network connection
-  doCheck = false;
-
-  propagatedBuildInputs = with python3Packages; [
-    requests
-    img2pdf
-    iso8601
-    beautifulsoup4
-    soupsieve
-    tabulate
-    future
-  ];
-
-  meta = {
-    homepage = "https://github.com/RicterZ/nhentai";
-    description = "CLI tool for downloading doujinshi from adult site(s)";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
-    mainProgram = "nhentai";
-  };
-}
diff --git a/pkgs/by-name/nh/nhentai/package.nix b/pkgs/by-name/nh/nhentai/package.nix
new file mode 100644
index 000000000000..e21c98bf58ea
--- /dev/null
+++ b/pkgs/by-name/nh/nhentai/package.nix
@@ -0,0 +1,37 @@
+{ lib
+, python3Packages
+, fetchFromGitHub
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "nhentai";
+  version = "0.5.3";
+
+  src = fetchFromGitHub {
+    owner = "RicterZ";
+    repo = pname;
+    rev = version;
+    hash = "sha256-SjWIctAyczjYGP4buXQBA/RcrdikMSuSBtfhORNmXMc=";
+  };
+
+  # tests require a network connection
+  doCheck = false;
+
+  propagatedBuildInputs = with python3Packages; [
+    requests
+    img2pdf
+    iso8601
+    beautifulsoup4
+    soupsieve
+    tabulate
+    future
+  ];
+
+  meta = {
+    homepage = "https://github.com/RicterZ/nhentai";
+    description = "CLI tool for downloading doujinshi from adult site(s)";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "nhentai";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b36b4132b3c2..db8be506f15d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40621,8 +40621,6 @@ with pkgs;
 
   nut = callPackage ../applications/misc/nut { };
 
-  nhentai = callPackage ../applications/misc/nhentai { };
-
   nsncd = callPackage ../os-specific/linux/nsncd { };
 
   nvd = callPackage ../tools/package-management/nvd { };
