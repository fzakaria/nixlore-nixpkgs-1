From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bitwarden-cli: avoid esbuild prebuilts
Date: Wed, 12 Feb 2025 21:55:46 +0000
Message-ID: <381559.patch.ebcbf1daa5c2@nixpkgs.nixlore.dev>
In-Reply-To: <381559@nixpkgs.nixlore.dev>
References: <381559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381559/commits/ebcbf1daa5c29a0facfdb869b34f40caa0b4fd10
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

esbuild binaries are being downloaded through npm. We can work around
this using an environment variable, but since there are 2 different
versions of esbuild being used in the lock file, we need to do some
juggling of this envvar.

Skipping those scripts also works and is less complex.
---
 pkgs/by-name/bi/bitwarden-cli/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
index 0ab09f914a83..e5e81886f0d6 100644
--- a/pkgs/by-name/bi/bitwarden-cli/package.nix
+++ b/pkgs/by-name/bi/bitwarden-cli/package.nix
@@ -50,6 +50,11 @@ buildNpmPackage rec {
 
   npmFlags = [ "--legacy-peer-deps" ];
 
+  npmRebuildFlags = [
+    # Avoid downloading prebuilt esbuild versions
+    "--ignore-scripts"
+  ];
+
   postConfigure = ''
     # we want to build everything from source
     shopt -s globstar
