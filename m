From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libid3tag: fix build for FreeBSD
Date: Thu, 06 Mar 2025 06:39:23 +0000
Message-ID: <387510.patch.022c6408d291@nixpkgs.nixlore.dev>
In-Reply-To: <387510@nixpkgs.nixlore.dev>
References: <387510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387510/commits/022c6408d2918abb0440fb9ba1ba49bd3737f723
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libid3tag/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libid3tag/package.nix b/pkgs/by-name/li/libid3tag/package.nix
index c8c9d8bf5103..ed496087d598 100644
--- a/pkgs/by-name/li/libid3tag/package.nix
+++ b/pkgs/by-name/li/libid3tag/package.nix
@@ -23,6 +23,12 @@ stdenv.mkDerivation rec {
     ./CVE-2017-11550-and-CVE-2017-11551.patch
   ];
 
+  # this can be removed when upstream autoreconfs itself
+  # since it's broken for FreeBSD and autoreconfHook doesn't work
+  postPatch = ''
+    sed -E -i -e 's/objformat=.*/objformat=elf/g' configure
+  '';
+
   preConfigure = ''
     configureFlagsArray+=(
       --includedir=$dev/include
