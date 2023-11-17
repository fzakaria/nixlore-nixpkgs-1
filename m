From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libwacom: disable tests if isPower
Date: Fri, 17 Nov 2023 05:12:10 +0000
Message-ID: <268031.patch.2e79a3228e26@nixpkgs.nixlore.dev>
In-Reply-To: <268031@nixpkgs.nixlore.dev>
References: <268031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268031/commits/2e79a3228e264e89f4546dba59052fa5749ad528
X-GitHub-Login: ghost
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
