From: "Kenny MacDermid" <kenny@macdermid.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.llm: 0.23 -> 0.24.2
Date: Mon, 21 Apr 2025 18:29:23 +0000
Message-ID: <400593.patch.a6c9f92c8a4d@nixpkgs.nixlore.dev>
In-Reply-To: <400593@nixpkgs.nixlore.dev>
References: <400593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400593/commits/a6c9f92c8a4d5d95d2df3b5be9dca2c686e57d50
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llm/001-disable-install-uninstall-commands.patch        | 4 ++--
 pkgs/development/python-modules/llm/default.nix             | 6 ++++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/llm/001-disable-install-uninstall-commands.patch b/pkgs/development/python-modules/llm/001-disable-install-uninstall-commands.patch
index cef7fba13343..39fd2b258391 100644
--- a/pkgs/development/python-modules/llm/001-disable-install-uninstall-commands.patch
+++ b/pkgs/development/python-modules/llm/001-disable-install-uninstall-commands.patch
@@ -2,7 +2,7 @@ diff --git a/llm/cli.py b/llm/cli.py
 index af37feb..18b078a 100644
 --- a/llm/cli.py
 +++ b/llm/cli.py
-@@ -1014,18 +1014,7 @@ def templates_path():
+@@ -2306,18 +2306,7 @@ def templates_path():
  )
  def install(packages, upgrade, editable, force_reinstall, no_cache_dir):
      """Install packages from PyPI into the same environment as LLM"""
@@ -22,7 +22,7 @@ index af37feb..18b078a 100644
  
  
  @cli.command()
-@@ -1033,8 +1022,7 @@ def install(packages, upgrade, editable, force_reinstall, no_cache_dir):
+@@ -2325,8 +2314,7 @@ def install(packages, upgrade, editable, force_reinstall, no_cache_dir):
  @click.option("-y", "--yes", is_flag=True, help="Don't ask for confirmation")
  def uninstall(packages, yes):
      """Uninstall Python packages from the LLM environment"""
diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index d273c815aeae..b60e3048f550 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -6,6 +6,7 @@
   pythonOlder,
   setuptools,
   click-default-group,
+  condense-json,
   numpy,
   openai,
   pip,
@@ -22,7 +23,7 @@
 let
   llm = buildPythonPackage rec {
     pname = "llm";
-    version = "0.23";
+    version = "0.24.2";
     pyproject = true;
 
     build-system = [ setuptools ];
@@ -33,13 +34,14 @@ let
       owner = "simonw";
       repo = "llm";
       tag = version;
-      hash = "sha256-jUWhdLZLHgrIP7trHvLBETQ764+k4ze5Swt2HYMqg4E=";
+      hash = "sha256-G5XKau8sN/AW9icSmJW9ht0wP77QdJkT5xmn7Ej4NeU=";
     };
 
     patches = [ ./001-disable-install-uninstall-commands.patch ];
 
     dependencies = [
       click-default-group
+      condense-json
       numpy
       openai
       pip
