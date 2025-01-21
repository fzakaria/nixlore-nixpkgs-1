From: "Dave Vasilevsky" <dave@vasilevsky.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow switcherooctl to find typelib
Date: Tue, 21 Jan 2025 00:26:00 +0000
Message-ID: <375411.patch.2a16a8a27f7a@nixpkgs.nixlore.dev>
In-Reply-To: <375411@nixpkgs.nixlore.dev>
References: <375411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375411/commits/2a16a8a27f7aa1b89511de338a64ecbf3658aa85
X-GitHub-Login: vasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #321590
---
 pkgs/by-name/sw/switcheroo-control/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sw/switcheroo-control/package.nix b/pkgs/by-name/sw/switcheroo-control/package.nix
index f6cff0ba3169..4d554dfdbf47 100644
--- a/pkgs/by-name/sw/switcheroo-control/package.nix
+++ b/pkgs/by-name/sw/switcheroo-control/package.nix
@@ -8,6 +8,7 @@
   pkg-config,
   glib,
   python3Packages,
+  wrapGAppsNoGuiHook,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -28,6 +29,7 @@ python3Packages.buildPythonApplication rec {
     ninja
     meson
     pkg-config
+    wrapGAppsNoGuiHook
   ];
 
   buildInputs = [
