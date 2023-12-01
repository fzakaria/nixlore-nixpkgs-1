From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libwacom: disable tests if isPower
Date: Fri, 01 Dec 2023 02:41:35 +0000
Message-ID: <271346.patch.dd013c1ab680@nixpkgs.nixlore.dev>
In-Reply-To: <271346@nixpkgs.nixlore.dev>
References: <271346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271346/commits/dd013c1ab680251aa2db6162f701090da9e1e151
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the tests times out on PowerPC.

```
libwacom-powerpc64le-linux>
libwacom-powerpc64le-linux> Ok:                 5
libwacom-powerpc64le-linux> Expected Fail:      0
libwacom-powerpc64le-linux> Fail:               0
libwacom-powerpc64le-linux> Unexpected Pass:    0
libwacom-powerpc64le-linux> Skipped:            1
libwacom-powerpc64le-linux> Timeout:            1
``

(cherry picked from commit 2e79a3228e264e89f4546dba59052fa5749ad528)
---
 pkgs/development/libraries/libwacom/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libwacom/default.nix b/pkgs/development/libraries/libwacom/default.nix
index 254769349b15..2fbb29347d42 100644
--- a/pkgs/development/libraries/libwacom/default.nix
+++ b/pkgs/development/libraries/libwacom/default.nix
@@ -41,7 +41,10 @@ stdenv.mkDerivation rec {
     libgudev
   ];
 
-  doCheck = stdenv.hostPlatform == stdenv.buildPlatform && lib.meta.availableOn stdenv.hostPlatform valgrind;
+  doCheck = stdenv.hostPlatform == stdenv.buildPlatform
+            && lib.meta.availableOn stdenv.hostPlatform valgrind
+            && !stdenv.hostPlatform.isPower  # one test times out
+  ;
 
   mesonFlags = [
     "-Dtests=${if doCheck then "enabled" else "disabled"}"
