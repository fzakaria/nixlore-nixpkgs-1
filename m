From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] openbsd: support structuredAttrs in setup hook
Date: Sun, 08 Sep 2024 20:28:01 +0000
Message-ID: <340592.patch.9e836fddfe89@nixpkgs.nixlore.dev>
In-Reply-To: <340592@nixpkgs.nixlore.dev>
References: <340592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340592/commits/9e836fddfe89e7a06e2094cbc64858c4cd9b2f1f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested openbsd.lorder with and without __structuredAttrs.
---
 .../bsd/openbsd/pkgs/openbsdSetupHook/setup-hook.sh           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/setup-hook.sh b/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/setup-hook.sh
index c0fee276fea3..e06dbda37c40 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/setup-hook.sh
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/setup-hook.sh
@@ -1,6 +1,6 @@
 addOpenBSDMakeFlags() {
-  makeFlags="INCSDIR=${!outputDev}/include $makeFlags"
-  makeFlags="MANDIR=${!outputMan}/share/man $makeFlags"
+  prependToVar makeFlags "INCSDIR=${!outputDev}/include"
+  prependToVar makeFlags "MANDIR=${!outputMan}/share/man"
 }
 
 fixOpenBSDInstallDirs() {
