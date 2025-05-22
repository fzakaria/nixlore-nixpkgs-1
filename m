From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] selinux-sandbox: fix building
Date: Thu, 22 May 2025 23:44:18 +0000
Message-ID: <409960.patch.e34d28b3f384@nixpkgs.nixlore.dev>
In-Reply-To: <409960@nixpkgs.nixlore.dev>
References: <409960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409960/commits/e34d28b3f3844a3e5969174c3a4239820976a25a
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
