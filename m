From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lighttpd: re-enable remaining disabled tests
Date: Fri, 20 Oct 2023 21:46:06 +0000
Message-ID: <262391.patch.bcd7575e591d@nixpkgs.nixlore.dev>
In-Reply-To: <262391@nixpkgs.nixlore.dev>
References: <262391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262391/commits/bcd7575e591d953db550bfb25b0d61a86423beca
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All tests work now.

(cherry picked from commit 409b6b8e0770a887d4695546306e252122fe10b8)
---
 pkgs/servers/http/lighttpd/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/servers/http/lighttpd/default.nix b/pkgs/servers/http/lighttpd/default.nix
index dbd1c7c9f525..0c83c2e750a0 100644
--- a/pkgs/servers/http/lighttpd/default.nix
+++ b/pkgs/servers/http/lighttpd/default.nix
@@ -24,12 +24,6 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs tests
-    # Linux sandbox has an empty hostname and not /etc/hosts, which fails some tests
-    sed -ire '/[$]self->{HOSTNAME} *=/i     if(length($name)==0) { $name = "127.0.0.1" }' tests/LightyTest.pm
-    # it's difficult to prevent this test from trying to use /var/tmp (which
-    # the sandbox doesn't have) so until libredirect has support for mkstemp
-    # calls it's easiest to disable it
-    sed -i '/test_mod_ssi/d' src/t/test_mod.c
   '';
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
