From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos-install: Update manpage
Date: Thu, 13 Mar 2025 11:57:33 +0000
Message-ID: <389487.patch.217a2955f5cf@nixpkgs.nixlore.dev>
In-Reply-To: <389487@nixpkgs.nixlore.dev>
References: <389487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389487/commits/217a2955f5cf45f94de7bfc66345e5cdd03bdad6
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-install now detects by-attrset configurations differently,
and uses system.nix filename instead of default.nix
---
 pkgs/by-name/ni/nixos-install/nixos-install.8 | 30 +++++++++++++------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.8 b/pkgs/by-name/ni/nixos-install/nixos-install.8
index e1af90a37d76..fa8597f55e3b 100644
--- a/pkgs/by-name/ni/nixos-install/nixos-install.8
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.8
@@ -33,9 +33,19 @@
 .Sh DESCRIPTION
 This command installs NixOS in the file system mounted on
 .Pa /mnt Ns
-, based on the NixOS configuration specified in
-.Pa /mnt/etc/nixos/configuration.nix Ns
-\&. It performs the following steps:
+, or defined through the
+.Fl -root
+option, based on the NixOS configuration specified in
+.Pa /mnt/etc/nixos/system.nix Ns
+,
+.Pa /mnt/etc/nixos/configuration.nix
+or specified through the
+.Fl -file Ns
+,
+.Fl -attr Ns
+or
+.Fl -flake Ns
+options. It performs the following steps:
 .
 .Bl -enum
 .It
@@ -114,7 +124,7 @@ output named
 \&.
 .
 .It Fl -file Ar path , Fl f Ar path
-Enable and build the NixOS system from the specified file. The file must
+Build the NixOS system from the specified file. The file must
 evaluate to an attribute set, and it must contain a valid NixOS configuration
 at attribute
 .Va attrPath Ns
@@ -127,17 +137,19 @@ function in nixpkgs or importing and calling
 from nixpkgs. If specified without
 .Fl -attr
 option, builds the configuration from the top-level
-attribute of the file.
+attribute set of the file.
 .
 .It Fl -attr Ar attrPath , Fl A Ar attrPath
-Enable and build the NixOS system from nix file and use the specified attribute
+Build the NixOS system from nix file and use the specified attribute
 path from file specified by the
 .Fl -file
 option. If specified without
 .Fl -file
-option, uses
-.Va [root] Ns Pa /etc/nixos/default.nix Ns
-\&.
+option, it tires to find
+.Pa system.nix
+in
+.Va root Ns Pa /etc/nixos Ns
+, in current directory and iteratively in parent directories.
 .
 .It Fl -channel Ar channel
 If this option is provided, do not copy the current
