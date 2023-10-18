From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] tomb: add all required dependencies with wrapProgram
Date: Wed, 18 Oct 2023 01:04:17 +0000
Message-ID: <261750.patch.99c8b3b70a3d@nixpkgs.nixlore.dev>
In-Reply-To: <261750@nixpkgs.nixlore.dev>
References: <261750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261750/commits/99c8b3b70a3d0989dfcd7dcf31e6b344af4f7085
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tomb/default.nix | 28 ++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/tomb/default.nix b/pkgs/os-specific/linux/tomb/default.nix
index 5fff28c3f276..4fad6e7547ea 100644
--- a/pkgs/os-specific/linux/tomb/default.nix
+++ b/pkgs/os-specific/linux/tomb/default.nix
@@ -3,16 +3,20 @@
 , fetchFromGitHub
 , substituteAll
 , makeWrapper
-, getent
-, gettext
 , zsh
-, pinentry
+, coreutils
 , cryptsetup
+, e2fsprogs
+, file
+, gawk
+, getent
+, gettext
+, gnugrep
 , gnupg
 , libargon2
 , lsof
+, pinentry
 , util-linux
-, e2fsprogs
 , nix-update-script
 }:
 
@@ -42,7 +46,21 @@ stdenv.mkDerivation rec {
     install -Dm644 doc/tomb.1 $out/share/man/man1/tomb.1
 
     wrapProgram $out/bin/tomb \
-      --prefix PATH : $out/bin:${lib.makeBinPath [ cryptsetup e2fsprogs getent gettext gnupg libargon2 lsof pinentry util-linux ]}
+      --prefix PATH : $out/bin:${lib.makeBinPath [
+          coreutils
+          cryptsetup
+          e2fsprogs
+          file
+          gawk
+          getent
+          gettext
+          gnugrep
+          gnupg
+          libargon2
+          lsof
+          pinentry
+          util-linux
+        ]}
   '';
 
   passthru = {
