From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python313Packages.fs: fix pyftplib>=1.5.10 compat
Date: Mon, 27 Jan 2025 09:03:16 +0000
Message-ID: <377253.patch.4d7e53b8e9be@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/4d7e53b8e9be773097c613bff41ad857b0cbcdb2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fs/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fs/default.nix b/pkgs/development/python-modules/fs/default.nix
index f67bb186ab6f..1d9031fabc6b 100644
--- a/pkgs/development/python-modules/fs/default.nix
+++ b/pkgs/development/python-modules/fs/default.nix
@@ -8,7 +8,6 @@
   psutil,
   pyftpdlib,
   pytestCheckHook,
-  pythonAtLeast,
   pythonOlder,
   pytz,
   setuptools,
@@ -27,6 +26,12 @@ buildPythonPackage rec {
     hash = "sha256-rpfH1RIT9LcLapWCklMCiQkN46fhWEHhCPvhRPBp0xM=";
   };
 
+  postPatch = ''
+    # https://github.com/PyFilesystem/pyfilesystem2/pull/591
+    substituteInPlace tests/test_ftpfs.py \
+      --replace ThreadedTestFTPd FtpdThreadWrapper
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
