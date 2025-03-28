From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] colord: cherry-pick fixes to systemd hardening
Date: Fri, 28 Mar 2025 23:43:31 +0000
Message-ID: <394141.patch.5a5b705dc7a5@nixpkgs.nixlore.dev>
In-Reply-To: <394141@nixpkgs.nixlore.dev>
References: <394141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394141/commits/5a5b705dc7a5e6a9bdbda4e687d9a56d08b7f606
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colord/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/co/colord/package.nix b/pkgs/by-name/co/colord/package.nix
index 679fcee04584..d4b99bf01cac 100644
--- a/pkgs/by-name/co/colord/package.nix
+++ b/pkgs/by-name/co/colord/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   nixosTests,
   bash-completion,
   glib,
@@ -56,6 +57,16 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Put installed tests into its own output
     ./installed-tests-path.patch
+    (fetchpatch {
+      # Fix writing to the database with ProtectSystem=strict, can be dropped on 1.4.8
+      url = "https://github.com/hughsie/colord/commit/08a32b2379fb5582f4312e59bf51a2823df56276.patch?full_index=1";
+      hash = "sha256-E8EXgvyd9jMXhQOO97ZOgv3oCTWcrbtS8IR0yQNyhyo=";
+    })
+    # Fix USB scanners not working with RestrictAddressFamilies, can be dropped on 1.4.8
+    (fetchpatch {
+      url = "https://github.com/hughsie/colord/commit/9283abd9c00468edb94d2a06d6fa3681cae2700d.patch?full_index=1";
+      hash = "sha256-hDA4bTuTJJxmSnmPUkVnYl2FYLoGFEBAeSDhVyr+Nhw=";
+    })
   ];
 
   postPatch = ''
