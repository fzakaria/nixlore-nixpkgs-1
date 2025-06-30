From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.rebiber: init at 1.3.0
Date: Mon, 30 Jun 2025 18:04:44 +0000
Message-ID: <421305.patch.726f5db11721@nixpkgs.nixlore.dev>
In-Reply-To: <421305@nixpkgs.nixlore.dev>
References: <421305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421305/commits/726f5db117214a5ed60d0a7b23cd170e91653489
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/yuchenlin/rebiber
---
 .../python-modules/rebiber/default.nix        | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/rebiber/default.nix

diff --git a/pkgs/development/python-modules/rebiber/default.nix b/pkgs/development/python-modules/rebiber/default.nix
new file mode 100644
index 000000000000..6714e9fbc3cf
--- /dev/null
+++ b/pkgs/development/python-modules/rebiber/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  bibtexparser,
+  requests,
+  tqdm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "rebiber";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "yuchenlin";
+    repo = "rebiber";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-feV6xVb9g2rDG7cPYvccVmJsJMGpevVTYDD82OCcR6Y=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    bibtexparser
+    requests
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "rebiber" ];
+
+  meta = {
+    description = "Simple tool to update bib entries with their official information (e.g., DBLP or the ACL anthology)";
+    homepage = "https://github.com/yuchenlin/rebiber";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ Luflosi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 82df39eb5e79..f5486f4cda23 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17886,6 +17886,8 @@ self: super: with self; {
 
   realtime = callPackage ../development/python-modules/realtime { };
 
+  rebiber = callPackage ../development/python-modules/rebiber { };
+
   rebulk = callPackage ../development/python-modules/rebulk { };
 
   recipe-scrapers = callPackage ../development/python-modules/recipe-scrapers { };
