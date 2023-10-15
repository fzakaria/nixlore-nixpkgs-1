From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ddclient: don't run preConfigure in installPhase
Date: Sun, 15 Oct 2023 16:01:56 +0000
Message-ID: <261241.patch.9e3aeb2199da@nixpkgs.nixlore.dev>
In-Reply-To: <261241@nixpkgs.nixlore.dev>
References: <261241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261241/commits/9e3aeb2199da62d460b6e351b52f7826de19bfbb
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running preConfigure is done to fix the perl shebang in ddclient from
plain perl to perl with modules. But there's a less ugly way: pass the
correct perl to ddclient at configure time.
---
 pkgs/tools/networking/ddclient/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/ddclient/default.nix b/pkgs/tools/networking/ddclient/default.nix
index 25223e9819dd..9d8aa47e2552 100644
--- a/pkgs/tools/networking/ddclient/default.nix
+++ b/pkgs/tools/networking/ddclient/default.nix
@@ -1,5 +1,8 @@
 { lib, fetchFromGitHub, perlPackages, autoreconfHook, iproute2, perl, curl }:
 
+let
+  myPerl = perl.withPackages (ps: [ ps.JSONPP ]);
+in
 perlPackages.buildPerlPackage rec {
   pname = "ddclient";
   version = "3.11.0_1";
@@ -19,13 +22,17 @@ perlPackages.buildPerlPackage rec {
 
   nativeBuildInputs = [ autoreconfHook ];
 
-  buildInputs = [ curl ] ++ (with perlPackages; [ JSONPP ]);
+  buildInputs = [ curl myPerl ];
+
+  # Prevent ddclient from picking up build time perl which is implicitly added
+  # by buildPerlPackage.
+  configureFlags = [
+    "--with-perl=${lib.getExe myPerl}"
+  ];
 
   installPhase = ''
     runHook preInstall
 
-    # patch sheebang ddclient script which only exists after buildPhase
-    preConfigure
     install -Dm755 ddclient $out/bin/ddclient
     install -Dm644 -t $out/share/doc/ddclient COP* README.* ChangeLog.md
 
