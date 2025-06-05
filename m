From: "Saturn745" <gitcommits.8lvon@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxc: fix nvidia runtime hook
Date: Thu, 05 Jun 2025 13:57:41 +0000
Message-ID: <414238.patch.58c0ff2a0a8a@nixpkgs.nixlore.dev>
In-Reply-To: <414238@nixpkgs.nixlore.dev>
References: <414238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414238/commits/58c0ff2a0a8a17b1bc422f43eb85f44a3cc399d0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the NVIDIA runtime hook by including
https://github.com/lxc/lxc/pull/4536

(cherry picked from commit ee8a72746ad0c595ac809d0393cc31ddd3bd7c6a)
---
 pkgs/by-name/lx/lxc/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/lx/lxc/package.nix b/pkgs/by-name/lx/lxc/package.nix
index 5c14f5f64172..14b13e73527d 100644
--- a/pkgs/by-name/lx/lxc/package.nix
+++ b/pkgs/by-name/lx/lxc/package.nix
@@ -17,6 +17,7 @@
   pkg-config,
   systemd,
 
+  fetchpatch,
   nix-update-script,
 }:
 
@@ -57,6 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
     # Fix hardcoded path of lxc-user-nic
     # This is needed to use unprivileged containers
     ./user-nic.diff
+
+    # Fixes https://github.com/zabbly/incus/issues/81
+    (fetchpatch {
+      name = "4536.patch";
+      url = "https://patch-diff.githubusercontent.com/raw/lxc/lxc/pull/4536.patch";
+      hash = "sha256-yEqK9deO2MhfPROPfBw44Z752Mc5bR8DBKl1KrGC+5c=";
+    })
   ];
 
   mesonFlags = [
