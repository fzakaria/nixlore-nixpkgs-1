From: =?utf-8?q?Jo=C3=A3o_Nogueira?= <22820003+c4f3z1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rush: fix and refactor
Date: Sat, 26 Apr 2025 14:18:00 +0000
Message-ID: <402045.patch.5de1c2c14b9d@nixpkgs.nixlore.dev>
In-Reply-To: <402045@nixpkgs.nixlore.dev>
References: <402045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402045/commits/5de1c2c14b9d5db98dc47809f5d2d05ab54155b8
X-GitHub-Login: c4f3z1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix database lookup (`--localstatedir=/var`);
- Rearrange some comments and line breaks;
- Start using `--replace-fail` (https://github.com/NixOS/nixpkgs/pull/314553);
---
 pkgs/by-name/ru/rush/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ru/rush/package.nix b/pkgs/by-name/ru/rush/package.nix
index cca8e1429a14..c8fc08062346 100644
--- a/pkgs/by-name/ru/rush/package.nix
+++ b/pkgs/by-name/ru/rush/package.nix
@@ -19,15 +19,20 @@ stdenv.mkDerivation rec {
   strictDeps = true;
   buildInputs = [ bash ];
 
-  # Make sure that Rush looks for rush.rc in a directory that users can
-  # modify easily.
-  configureFlags = [ "--sysconfdir=/etc" ];
-  # Prevent “make install” from trying to copy something to
-  # /etc/rush.rc.
+  configureFlags = [
+    # Make sure that rushwho can read/write to its database at /var/rush.
+    "--localstatedir=/var"
+
+    # Make sure that rush looks for rush.rc in a directory that users can modify easily.
+    "--sysconfdir=/etc"
+  ];
+
+  # Prevent “make install” from trying to copy something to /etc/rush.rc.
   installFlags = [ "sysconfdir=$(out)/etc" ];
+
   postInstall = ''
     substituteInPlace $out/bin/rush-po \
-      --replace "exec perl" "exec ${lib.getExe perl}"
+      --replace-fail "exec perl" "exec ${lib.getExe perl}"
   '';
 
   doCheck = true;
