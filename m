From: "tu-maurice" <madmaurice@zom.bi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] security-wrapper: Fix dependencies
Date: Fri, 30 Aug 2024 16:19:03 +0000
Message-ID: <338432.patch.1869073e3571@nixpkgs.nixlore.dev>
In-Reply-To: <338432@nixpkgs.nixlore.dev>
References: <338432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338432/commits/1869073e35717f537de5a6fca8883f244068fb54
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper program only needs the linuxHeaders during build, not as a
dependency on the target system.
---
 nixos/modules/security/wrappers/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
index ca4b27bff180..3b502038f861 100644
--- a/nixos/modules/security/wrappers/wrapper.nix
+++ b/nixos/modules/security/wrappers/wrapper.nix
@@ -3,7 +3,7 @@
 # $ nix-build -E 'with import <nixpkgs> {}; pkgs.callPackage ./wrapper.nix { sourceProg = "${pkgs.hello}/bin/hello"; debug = true; }'
 stdenv.mkDerivation {
   name = "security-wrapper-${baseNameOf sourceProg}";
-  buildInputs = [ linuxHeaders ];
+  nativeBuildInputs = [ linuxHeaders ];
   dontUnpack = true;
   CFLAGS = [
     ''-DSOURCE_PROG="${sourceProg}"''
