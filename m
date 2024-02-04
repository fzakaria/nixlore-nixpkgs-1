From: "Derek Hansen" <dereklh24@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.rhdf5: fix build on aarch64-darwin
Date: Sun, 04 Feb 2024 01:15:53 +0000
Message-ID: <286191.patch.aa866f5189da@nixpkgs.nixlore.dev>
In-Reply-To: <286191@nixpkgs.nixlore.dev>
References: <286191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286191/commits/aa866f5189da9c10698bdedac63973bd388474a1
X-GitHub-Login: dereklhansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/patches/rhdf5.patch | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/patches/rhdf5.patch b/pkgs/development/r-modules/patches/rhdf5.patch
index eb2f28d01876..129a8a225f0d 100644
--- a/pkgs/development/r-modules/patches/rhdf5.patch
+++ b/pkgs/development/r-modules/patches/rhdf5.patch
@@ -35,11 +35,12 @@ index b326444..5d58b4a 100644
    /* return value of lock attempt */
    PROTECT(Rval = allocVector(INTSXP, 1));
 diff --git a/src/h5testLock.h b/src/h5testLock.h
-index 2c1c5e4..660c747 100644
+index 2c1c5e4..25914ff 100644
 --- a/src/h5testLock.h
 +++ b/src/h5testLock.h
-@@ -1,5 +1,4 @@
+@@ -1,5 +1,5 @@
  #include <fcntl.h>
++#include <unistd.h>
  #include "myhdf5.h"
 -#include <H5private.h>
  
