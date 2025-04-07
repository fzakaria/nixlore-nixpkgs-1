From: "Ralph Seichter" <github@seichter.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stown: add nix-update-script
Date: Mon, 07 Apr 2025 17:29:55 +0000
Message-ID: <396866.patch.0f1c26ceec17@nixpkgs.nixlore.dev>
In-Reply-To: <396866@nixpkgs.nixlore.dev>
References: <396866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396866/commits/0f1c26ceec176d3ee05f8a345c3a4b69fa296e5d
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stown/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/st/stown/package.nix b/pkgs/by-name/st/stown/package.nix
index 7a85908e97b0..b4a5013a10f5 100644
--- a/pkgs/by-name/st/stown/package.nix
+++ b/pkgs/by-name/st/stown/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   tree,
   versionCheckHook,
+  nix-update-script,
 }:
 let
   version = "1.2.0";
@@ -30,6 +31,8 @@ python3Packages.buildPythonApplication {
     versionCheckHook
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Manage file system object mapping via symlinks. Lightweight alternative to GNU Stow";
     homepage = "https://www.seichter.de/stown/";
