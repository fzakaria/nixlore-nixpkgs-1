From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pat: patch creation of configdir in prehook
Date: Sat, 26 Oct 2024 19:33:05 +0000
Message-ID: <351515.patch.a4507247be21@nixpkgs.nixlore.dev>
In-Reply-To: <351515@nixpkgs.nixlore.dev>
References: <351515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351515/commits/a4507247be21d2579d1ab23be75eb46a4ab8c05f
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include patch that was merged upstream until next release:
  https://github.com/la5nta/pat/pull/449
---
 pkgs/by-name/pa/pat/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/pa/pat/package.nix b/pkgs/by-name/pa/pat/package.nix
index 6fe616312109..0352ef2c6cd9 100644
--- a/pkgs/by-name/pa/pat/package.nix
+++ b/pkgs/by-name/pa/pat/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   libax25,
   installShellFiles,
+  fetchpatch,
 }:
 
 buildGoModule rec {
@@ -18,6 +19,15 @@ buildGoModule rec {
     hash = "sha256-JlqYdsAXs3pS5i59tiel+gxQsTrn5mUs0qLzjHxGZU0=";
   };
 
+  # Remove upon next release since upstream is fixed
+  # https://github.com/la5nta/pat/pull/449
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/la5nta/pat/commit/5604eac8853216d96d49d7d9947bdc514e195538.patch";
+      sha256 = "sha256-Z9uoZLlhdCslULUxGkc4ao4ptC4ImWzSrfabSA5S/PE=";
+    })
+  ];
+
   vendorHash = "sha256-Z6p0wiOY5l++nch64BJWGXleBgUNecTDm+yVCnmXvtU=";
 
   ldflags = [
