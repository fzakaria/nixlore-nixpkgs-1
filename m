From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] targetcli: rename to targetcli-fb
Date: Fri, 14 Mar 2025 16:52:13 +0000
Message-ID: <389871.patch.6e79d0d383c2@nixpkgs.nixlore.dev>
In-Reply-To: <389871@nixpkgs.nixlore.dev>
References: <389871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389871/commits/6e79d0d383c2dd3770d12495fea84a0f35a298fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/iscsi/target.nix      |  2 +-
 pkgs/by-name/ta/targetcli-fb/package.nix      | 58 +++++++++++++++++++
 pkgs/by-name/ta/targetcli/package.nix         | 58 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 60 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/ta/targetcli-fb/package.nix
 delete mode 100644 pkgs/by-name/ta/targetcli/package.nix

diff --git a/nixos/modules/services/networking/iscsi/target.nix b/nixos/modules/services/networking/iscsi/target.nix
index f6c0739d0622..3154271b4dd6 100644
--- a/nixos/modules/services/networking/iscsi/target.nix
+++ b/nixos/modules/services/networking/iscsi/target.nix
@@ -34,7 +34,7 @@ in
       mode = "0600";
     };
 
-    environment.systemPackages = with pkgs; [ targetcli ];
+    environment.systemPackages = with pkgs; [ targetcli-fb ];
 
     boot.kernelModules = [
       "configfs"
diff --git a/pkgs/by-name/ta/targetcli-fb/package.nix b/pkgs/by-name/ta/targetcli-fb/package.nix
new file mode 100644
index 000000000000..dd169518ef0e
--- /dev/null
+++ b/pkgs/by-name/ta/targetcli-fb/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nixosTests,
+  wrapGAppsNoGuiHook,
+  gobject-introspection,
+  glib,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "targetcli-fb";
+  version = "3.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "open-iscsi";
+    repo = "targetcli-fb";
+    tag = "v${version}";
+    hash = "sha256-jRujBgUdeJY8ekVBDscitajDhYohlx/BS4wn+jFkZSg=";
+  };
+
+  build-system = with python3Packages; [
+    hatch-vcs
+    hatchling
+  ];
+
+  nativeBuildInputs = [
+    wrapGAppsNoGuiHook
+    gobject-introspection
+  ];
+  buildInputs = [ glib ];
+
+  dependencies = with python3Packages; [
+    configshell
+    rtslib-fb
+    pygobject3
+  ];
+
+  postInstall = ''
+    install -D targetcli.8 -t $out/share/man/man8/
+    install -D targetclid.8 -t $out/share/man/man8/
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) iscsi-root;
+  };
+
+  meta = {
+    description = "Command shell for managing the Linux LIO kernel target";
+    homepage = "https://github.com/open-iscsi/targetcli-fb";
+    changelog = "https://github.com/open-iscsi/targetcli-fb/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+    mainProgram = "targetcli";
+  };
+}
diff --git a/pkgs/by-name/ta/targetcli/package.nix b/pkgs/by-name/ta/targetcli/package.nix
deleted file mode 100644
index d34ab31b9d3a..000000000000
--- a/pkgs/by-name/ta/targetcli/package.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  nixosTests,
-  wrapGAppsNoGuiHook,
-  gobject-introspection,
-  glib,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "targetcli";
-  version = "3.0.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "open-iscsi";
-    repo = "targetcli-fb";
-    tag = "v${version}";
-    hash = "sha256-jRujBgUdeJY8ekVBDscitajDhYohlx/BS4wn+jFkZSg=";
-  };
-
-  build-system = with python3Packages; [
-    hatch-vcs
-    hatchling
-  ];
-
-  nativeBuildInputs = [
-    wrapGAppsNoGuiHook
-    gobject-introspection
-  ];
-  buildInputs = [ glib ];
-
-  dependencies = with python3Packages; [
-    configshell
-    rtslib-fb
-    pygobject3
-  ];
-
-  postInstall = ''
-    install -D targetcli.8 -t $out/share/man/man8/
-    install -D targetclid.8 -t $out/share/man/man8/
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) iscsi-root;
-  };
-
-  meta = {
-    description = "Command shell for managing the Linux LIO kernel target";
-    homepage = "https://github.com/open-iscsi/targetcli-fb";
-    changelog = "https://github.com/open-iscsi/targetcli-fb/releases/tag/v${version}";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-    mainProgram = "targetcli";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e9aab7b7b809..601b40ab9992 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1473,6 +1473,7 @@ mapAliases {
   taskwarrior = lib.warnOnInstantiate "taskwarrior was replaced by taskwarrior3, which requires manual transition from taskwarrior 2.6, read upstream's docs: https://taskwarrior.org/docs/upgrade-3/" taskwarrior2;
   taplo-cli = taplo; # Added 2022-07-30
   taplo-lsp = taplo; # Added 2022-07-30
+  targetcli = targetcli-fb; # Added 2025-03-14
   taro = taproot-assets; # Added 2023-07-04
   tbb_2021_5 = throw "tbb_2021_5 has been removed from nixpkgs, as it broke with GCC 14";
   tcl-fcgi = tclPackages.tcl-fcgi; # Added 2024-10-02
