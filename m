From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] quickemu: decrease windows ram requirements
Date: Fri, 05 Jul 2024 07:45:59 +0000
Message-ID: <324760.patch.fdc755798c54@nixpkgs.nixlore.dev>
In-Reply-To: <324760@nixpkgs.nixlore.dev>
References: <324760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324760/commits/fdc755798c54752034cd087cd7ee3967df2570a7
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backports #316758
(cherry picked from commit 1fe0639a8bf30c22f2ca2e33a77576e4055b5231)
---
 pkgs/by-name/qu/quickemu/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/qu/quickemu/package.nix b/pkgs/by-name/qu/quickemu/package.nix
index 664da83ba62b..b650ef91f88e 100644
--- a/pkgs/by-name/qu/quickemu/package.nix
+++ b/pkgs/by-name/qu/quickemu/package.nix
@@ -28,6 +28,7 @@
   quickemu,
   testers,
   installShellFiles,
+  fetchpatch2,
 }:
 let
   runtimePaths = [
@@ -73,6 +74,16 @@ stdenv.mkDerivation (finalAttrs: {
       quickemu
   '';
 
+  patches = [
+    # reduces windows vm ram requirements to 4G, to match microsoft recommendations
+    # TODO: remove on next release
+    (fetchpatch2 {
+      name = "decrease-windows-ram-requirements.patch";
+      url = "https://github.com/quickemu-project/quickemu/commit/f51697593a4650c5486661292e2febe1d16f8c71.patch";
+      hash = "sha256-J5hIvQGtkufOcjk2FZN65iox/W2zkLlg+Veg9TF11Fs=";
+    })
+  ];
+
   nativeBuildInputs = [
     makeWrapper
     installShellFiles
