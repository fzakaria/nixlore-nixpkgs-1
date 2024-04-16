From: "Matej Cotman" <matej.cotman@eficode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feat(apacheHttpd): add utils output
Date: Tue, 16 Apr 2024 08:34:34 +0000
Message-ID: <304492.patch.edb44345e98d@nixpkgs.nixlore.dev>
In-Reply-To: <304492@nixpkgs.nixlore.dev>
References: <304492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304492/commits/edb44345e98df83c5f59e77b3f109ccab0c64f84
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/apache-httpd/2.4.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
index b3d499415dde..cf464fe411b2 100644
--- a/pkgs/servers/http/apache-httpd/2.4.nix
+++ b/pkgs/servers/http/apache-httpd/2.4.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   };
 
   # FIXME: -dev depends on -doc
-  outputs = [ "out" "dev" "man" "doc" ];
+  outputs = [ "out" "dev" "man" "doc" "utils" ];
   setOutputFlags = false; # it would move $out/modules, etc.
 
   nativeBuildInputs = [ which ];
@@ -81,6 +81,8 @@ stdenv.mkDerivation rec {
     mv $out/manual $doc/share/doc/httpd
     mkdir -p $dev/bin
     mv $out/bin/apxs $dev/bin/apxs
+    mkdir -p $utils/bin
+    cp $out/bin/{ab,checkgid,fcgistarter,htcacheclean,htdbm,htdigest,htpasswd,logresolve,rotatelogs} $utils/bin/
   '';
 
   passthru = {
