From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] podman: add vfkit to PATH for darwin
Date: Sun, 08 Sep 2024 15:14:31 +0000
Message-ID: <340536.patch.6a31cde1c209@nixpkgs.nixlore.dev>
In-Reply-To: <340536@nixpkgs.nixlore.dev>
References: <340536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340536/commits/6a31cde1c209372461764b5bdc4704ca5a9550de
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eeed74efe3330459c77313f220b10e4bfc55f45d)
---
 pkgs/applications/virtualization/podman/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
index 1d5cb70e5886..d7bd2fccf596 100644
--- a/pkgs/applications/virtualization/podman/default.nix
+++ b/pkgs/applications/virtualization/podman/default.nix
@@ -33,6 +33,7 @@
 , aardvark-dns
 , netavark
 , passt
+, vfkit
 , testers
 , podman
 }:
@@ -44,6 +45,8 @@ let
     util-linux
     iptables
     iproute2
+  ] ++ lib.optionals stdenv.isDarwin [
+    vfkit
   ] ++ extraPackages);
 
   helpersBin = symlinkJoin {
