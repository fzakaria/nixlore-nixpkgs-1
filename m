From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] platformio: add missing dependencies for using platformio in build sandbox
Date: Wed, 01 Jan 2025 13:05:25 +0000
Message-ID: <369949.patch.e12e31564a69@nixpkgs.nixlore.dev>
In-Reply-To: <369949@nixpkgs.nixlore.dev>
References: <369949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369949/commits/e12e31564a693c01f8afac248eb8ec43730f11e7
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/platformio/core.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
index e9071fa1ab24..b65b3dc6b53f 100644
--- a/pkgs/development/embedded/platformio/core.nix
+++ b/pkgs/development/embedded/platformio/core.nix
@@ -73,6 +73,7 @@ buildPythonApplication rec {
       git
       lockfile
       marshmallow
+      pip
       pyelftools
       pyserial
       requests
@@ -82,8 +83,10 @@ buildPythonApplication rec {
       starlette
       tabulate
       uvicorn
+      wheel
       wsproto
       zeroconf
+      zopfli
     ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
       chardet
