From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libselinux: 3.6 -> 3.7
Date: Sat, 14 Sep 2024 07:38:51 +0000
Message-ID: <341765.patch.905c36a52eb9@nixpkgs.nixlore.dev>
In-Reply-To: <341765@nixpkgs.nixlore.dev>
References: <341765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341765/commits/905c36a52eb9a063e0c96f8d8313e7620d03be53
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libselinux/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/libselinux/default.nix b/pkgs/os-specific/linux/libselinux/default.nix
index 583f6af2bc67..9eaef9a92e31 100644
--- a/pkgs/os-specific/linux/libselinux/default.nix
+++ b/pkgs/os-specific/linux/libselinux/default.nix
@@ -8,14 +8,14 @@ assert enablePython -> swig != null && python3 != null;
 
 stdenv.mkDerivation (rec {
   pname = "libselinux";
-  version = "3.6";
+  version = "3.7";
   inherit (libsepol) se_url;
 
   outputs = [ "bin" "out" "dev" "man" ] ++ lib.optional enablePython "py";
 
   src = fetchurl {
     url = "${se_url}/${version}/libselinux-${version}.tar.gz";
-    hash = "sha256-uk4O80snDnZypeXxtSP+K+qzpAuzPZOJ9K06hyjyG1I=";
+    hash = "sha256-6gP0LROk+VdXmX26jPCyYyH6xdLxZEGLTMhWqS0rF70=";
   };
 
   patches = [
