From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] selinux-sandbox: fix building
Date: Sun, 25 May 2025 10:00:23 +0000
Message-ID: <410753.patch.c0d22180c5ee@nixpkgs.nixlore.dev>
In-Reply-To: <410753@nixpkgs.nixlore.dev>
References: <410753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410753/commits/c0d22180c5ee3318517d5783f8d3c248b66ff665
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e34d28b3f3844a3e5969174c3a4239820976a25a)
---
 pkgs/by-name/se/selinux-sandbox/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/selinux-sandbox/package.nix b/pkgs/by-name/se/selinux-sandbox/package.nix
index 62e5f2761fcb..ec786c08040b 100644
--- a/pkgs/by-name/se/selinux-sandbox/package.nix
+++ b/pkgs/by-name/se/selinux-sandbox/package.nix
@@ -12,6 +12,7 @@
   xorgserver,
   openbox,
   xmodmap,
+  libselinux,
 }:
 
 # this is python3 only as it depends on selinux-python
@@ -39,6 +40,7 @@ stdenv.mkDerivation rec {
     openbox
     xmodmap
     dbus
+    libselinux
   ];
   propagatedBuildInputs = [
     pygobject3
