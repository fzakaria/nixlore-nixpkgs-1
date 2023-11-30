From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python311Packages.auditwheel: add meta.mainProgram
Date: Thu, 30 Nov 2023 16:40:50 +0000
Message-ID: <271225.patch.4bba00b7b9c0@nixpkgs.nixlore.dev>
In-Reply-To: <271225@nixpkgs.nixlore.dev>
References: <271225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271225/commits/4bba00b7b9c0ab30310203734c9836a16b8f0eef
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/auditwheel/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/auditwheel/default.nix b/pkgs/development/python-modules/auditwheel/default.nix
index e5aff0c3e7c9..2ad8427ca2f8 100644
--- a/pkgs/development/python-modules/auditwheel/default.nix
+++ b/pkgs/development/python-modules/auditwheel/default.nix
@@ -9,8 +9,8 @@
 , pytestCheckHook
 # non-python dependencies
 , bzip2
-, patchelf
 , gnutar
+, patchelf
 , unzip
 }:
 
@@ -63,6 +63,7 @@ buildPythonPackage rec {
       bsd2  # from https://github.com/matthew-brett/delocate
       bsd3  # from https://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-projects/pax-utils/lddtree.py
     ];
+    mainProgram = "auditwheel";
     maintainers = with maintainers; [ davhau ];
     platforms = platforms.linux;
   };
