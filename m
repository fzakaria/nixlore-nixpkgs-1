From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pyinotify: add pythonImportsCheck for itself
Date: Tue, 09 Jul 2024 00:37:19 +0000
Message-ID: <325685.patch.adb0bda124e1@nixpkgs.nixlore.dev>
In-Reply-To: <325685@nixpkgs.nixlore.dev>
References: <325685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325685/commits/adb0bda124e17e7bc81bd02f257de92517ae12f0
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyinotify/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyinotify/default.nix b/pkgs/development/python-modules/pyinotify/default.nix
index 4fbb435db53b..5d0b22bfe31f 100644
--- a/pkgs/development/python-modules/pyinotify/default.nix
+++ b/pkgs/development/python-modules/pyinotify/default.nix
@@ -17,6 +17,8 @@ buildPythonPackage rec {
   # No tests distributed
   doCheck = false;
 
+  pythonImportsCheck = [ "pyinotify" ];
+
   meta = with lib; {
     homepage = "https://github.com/seb-m/pyinotify/wiki";
     description = "Monitor filesystems events on Linux platforms with inotify";
