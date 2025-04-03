From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/33] mkosi: use python instead of python3
Date: Thu, 03 Apr 2025 15:25:06 +0000
Message-ID: <395785.patch.5390bbab35c6@nixpkgs.nixlore.dev>
In-Reply-To: <395785@nixpkgs.nixlore.dev>
References: <395785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395785/commits/5390bbab35c658b539341602e6a169a16b34314e
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/mkosi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
index 5dcf220a6107..6f2fdc6eefe4 100644
--- a/pkgs/tools/virtualization/mkosi/default.nix
+++ b/pkgs/tools/virtualization/mkosi/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   stdenv,
-  python3,
   systemd,
   pandoc,
   kmod,
@@ -16,6 +15,7 @@
   replaceVars,
 
   # Python packages
+  python,
   setuptools,
   setuptools-scm,
   wheel,
@@ -46,7 +46,7 @@ let
     withKernelInstall = true;
   };
 
-  python3pefile = python3.withPackages (_: [ pefile ]);
+  python3pefile = python.withPackages (_: [ pefile ]);
 
   deps =
     [
