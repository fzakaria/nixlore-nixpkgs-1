From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] incus: 6.8.0 -> 6.9.0
Date: Sun, 09 Feb 2025 22:27:14 +0000
Message-ID: <380742.patch.072414dd7434@nixpkgs.nixlore.dev>
In-Reply-To: <380742@nixpkgs.nixlore.dev>
References: <380742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380742/commits/072414dd74349e25a0f96f6635d1a98b4fabae9d
X-GitHub-Login: AaronVerDow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://discuss.linuxcontainers.org/t/incus-6-9-has-been-released/22679
https://github.com/lxc/incus/releases/tag/v6.9.0
(cherry picked from commit b457d4c76beace1b85f9edacc3a4103c328ed73b)
---
 pkgs/by-name/in/incus/generic.nix | 10 ++--
 pkgs/by-name/in/incus/lts.nix     |  5 +-
 pkgs/by-name/in/incus/package.nix |  9 ++--
 pkgs/by-name/in/incus/update.py   | 86 -------------------------------
 4 files changed, 15 insertions(+), 95 deletions(-)
 delete mode 100755 pkgs/by-name/in/incus/update.py

diff --git a/pkgs/by-name/in/incus/generic.nix b/pkgs/by-name/in/incus/generic.nix
index fda8a541bc25..0954032da23c 100644
--- a/pkgs/by-name/in/incus/generic.nix
+++ b/pkgs/by-name/in/incus/generic.nix
@@ -2,7 +2,7 @@
   hash,
   lts ? false,
   patches ? [ ],
-  updateScriptArgs ? "",
+  nixUpdateExtraArgs ? [ ],
   vendorHash,
   version,
 }:
@@ -12,7 +12,6 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  writeScript,
   acl,
   cowsql,
   libcap,
@@ -21,6 +20,7 @@
   sqlite,
   udev,
   installShellFiles,
+  nix-update-script,
   nixosTests,
 }:
 
@@ -128,9 +128,9 @@ buildGoModule rec {
 
     ui = callPackage ./ui.nix { };
 
-    updateScript = writeScript "ovs-update.py" ''
-      ${./update.py} ${updateScriptArgs}
-    '';
+    updateScript = nix-update-script {
+      extraArgs = nixUpdateExtraArgs;
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/in/incus/lts.nix b/pkgs/by-name/in/incus/lts.nix
index 94b30f5d39b9..a6cbeffb08d4 100644
--- a/pkgs/by-name/in/incus/lts.nix
+++ b/pkgs/by-name/in/incus/lts.nix
@@ -8,5 +8,8 @@ import ./generic.nix {
     ./0c37b7e3ec65b4d0e166e2127d9f1835320165b8.patch
   ];
   lts = true;
-  updateScriptArgs = "--lts --regex '6.0.*'";
+  nixUpdateExtraArgs = [
+    "--version-regex=^v(6\\.0\\.[0-9]+)$"
+    "--override-filename=pkgs/by-name/in/incus/lts.nix"
+  ];
 }
diff --git a/pkgs/by-name/in/incus/package.nix b/pkgs/by-name/in/incus/package.nix
index 551987d1c16e..56dc51e57065 100644
--- a/pkgs/by-name/in/incus/package.nix
+++ b/pkgs/by-name/in/incus/package.nix
@@ -1,6 +1,9 @@
 import ./generic.nix {
-  hash = "sha256-Ir+cT+2xA+L4kBXhwA0XXE/D8zjMPGYiwW0VrEdobZ4=";
-  version = "6.8.0";
-  vendorHash = "sha256-CDLq41AB2Y9nYlTuXZaAOgwXIin9CbqSXCFoigsc14A=";
+  hash = "sha256-bi++GJLLYlX8JZwmxx4S2EGALuwVOGW4G7u2Nv6s26k=";
+  version = "6.9.0";
+  vendorHash = "sha256-aYQOKO5RMPqChV6hXPBfSLKdfCuS+BFVmpakJX7swKg=";
   patches = [ ];
+  nixUpdateExtraArgs = [
+    "--override-filename=pkgs/by-name/in/incus/package.nix"
+  ];
 }
diff --git a/pkgs/by-name/in/incus/update.py b/pkgs/by-name/in/incus/update.py
deleted file mode 100755
index e0a23f2fd65f..000000000000
--- a/pkgs/by-name/in/incus/update.py
+++ /dev/null
@@ -1,86 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i python -p python3 python3Packages.looseversion common-updater-scripts nurl
-
-import argparse
-import json
-import os
-import re
-from looseversion import LooseVersion
-from subprocess import run
-
-parser = argparse.ArgumentParser()
-parser.add_argument("--lts", action="store_true")
-parser.add_argument("--regex")
-args = parser.parse_args()
-
-nixpkgs_path = os.environ["PWD"]
-
-attr = "incus"
-file = "pkgs/by-name/in/incus/package.nix"
-if args.lts:
-    attr = "incus-lts"
-    file = "pkgs/by-name/in/incus/lts.nix"
-
-tags = (
-    run(["list-git-tags", "--url=https://github.com/lxc/incus"], capture_output=True)
-    .stdout.decode("utf-8")
-    .splitlines()
-)
-tags = [t.lstrip("v") for t in tags]
-
-latest_version = "0"
-for tag in tags:
-    if args.regex is not None and not re.match(args.regex, tag):
-        continue
-
-    if LooseVersion(tag) > LooseVersion(latest_version):
-        latest_version = tag
-
-current_version = (
-    run(
-        ["nix", "eval", "--raw", "-f", "default.nix", f"{attr}.version"],
-        capture_output=True,
-    )
-    .stdout.decode("utf-8")
-    .strip()
-)
-
-if LooseVersion(latest_version) <= LooseVersion(current_version):
-    print("No update available")
-    exit(0)
-
-print(f"Found new version {latest_version} > {current_version}")
-
-run(["update-source-version", attr, latest_version, f"--file={file}"])
-
-file_content: str
-
-with open(file, "r+") as f:
-    file_content = f.read()
-    file_content = re.sub(
-        'vendorHash = "sha256-.*"',
-        'vendorHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="',
-        file_content,
-    )
-    f.seek(0)
-    f.write(file_content)
-
-print("Generating new vendorHash")
-
-latest_vendor_hash = (
-    run(
-        ["nurl", "--expr", f"(import {nixpkgs_path} {{}}).{attr}.goModules"],
-        capture_output=True,
-    )
-    .stdout.decode("utf-8")
-    .strip()
-)
-
-file_content = file_content.replace(
-    "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=", latest_vendor_hash
-)
-
-with open(file, "w") as f:
-    f.write(file_content)
-
-print("Done")
