From: "Brian Kubisiak" <brian@kubisiak.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genimage: use runtimeShell as the default shell
Date: Fri, 11 Dec 2026 15:44:36 +0000
Message-ID: <600859.patch.e795da1fdd05@nixpkgs.nixlore.dev>
In-Reply-To: <600859@nixpkgs.nixlore.dev>
References: <600859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600859/commits/e795da1fdd059b5e3a5f018e87257a5f19b75c35
X-GitHub-Login: brian-kubisiak-skydio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes genimage's dependency on the host system's /bin/sh and
fixes cross-compilation.
---
 pkgs/by-name/ge/genimage/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ge/genimage/package.nix b/pkgs/by-name/ge/genimage/package.nix
index 5fa6e839fe27..ddc78d2e6633 100644
--- a/pkgs/by-name/ge/genimage/package.nix
+++ b/pkgs/by-name/ge/genimage/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   libconfuse,
   gettext,
+  runtimeShell,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
   ];
 
+  configureFlags = [ "--with-shell=${runtimeShell}" ];
+
   postInstall = ''
     # As there is no manpage or built-in --help, add the README file for
     # documentation.
