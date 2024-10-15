From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gokrazy: unstable-2023-08-12 -> 0-unstable-2024-09-27
Date: Tue, 15 Oct 2024 08:14:02 +0000
Message-ID: <348729.patch.d03988fc725e@nixpkgs.nixlore.dev>
In-Reply-To: <348729@nixpkgs.nixlore.dev>
References: <348729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348729/commits/d03988fc725e448c80a272c0112fe041cf782792
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>
---
 pkgs/development/misc/gokrazy/default.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/misc/gokrazy/default.nix b/pkgs/development/misc/gokrazy/default.nix
index dfc29a0af08e..ce6dd7b5f08f 100644
--- a/pkgs/development/misc/gokrazy/default.nix
+++ b/pkgs/development/misc/gokrazy/default.nix
@@ -1,19 +1,27 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
 
 buildGoModule rec {
   pname = "gokrazy";
-  version = "unstable-2023-08-12";
+  version = "0-unstable-2024-09-27";
 
   src = fetchFromGitHub {
     owner = "gokrazy";
     repo = "tools";
-    rev = "23cde3b0d858497a63c21e93ad30859bf197995f";
-    hash = "sha256-oqtkC04TaOkcXkGAZzATCBA0XnFsx7bSGP9ODyhgAxQ=";
+    rev = "6bec690fe5cdabca7aeec52257118d4ff7d7b060";
+    hash = "sha256-EJ0qEsXhBssWUrzyhtL0So0Yaxzr843QNwoE0tppeuk=";
   };
 
-  vendorHash = "sha256-rIIMqYMgLNCMYEH+44v79i8yGbHDmUY21X3h1E2jP9Q=";
+  vendorHash = "sha256-B/46VGCbLE/6LgW2wfKoHI9cyveE6hE/AfAZzIG5J+g=";
 
-  ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.Version=${version}"
+  ];
 
   subPackages = [ "cmd/gok" ];
 
