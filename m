From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildMozillaMach: provide distutils via setuptools
Date: Thu, 27 Jun 2024 12:53:23 +0000
Message-ID: <322905.patch.38a600a570a9@nixpkgs.nixlore.dev>
In-Reply-To: <322905@nixpkgs.nixlore.dev>
References: <322905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322905/commits/38a600a570a9cd685e289303cce51e12ee4d2c5a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only required for 115, not for 127.

Providing Python 3.11 does not work, because Python 3.12 gets propagated
in from some dependency and takes precedence.
---
 pkgs/applications/networking/browsers/firefox/common.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 4d28004a0d0d..17bbc42dc2b8 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -296,7 +296,10 @@ buildStdenv.mkDerivation {
     nodejs
     perl
     pkg-config
-    python3
+    (python3.withPackages (ps: with ps; [
+      # https://bugzilla.mozilla.org/show_bug.cgi?id=1743785
+      setuptools
+    ]))
     rust-cbindgen
     rustPlatform.bindgenHook
     rustc
