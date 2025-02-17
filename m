From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rspamd: remove nixspam blocklist
Date: Mon, 17 Feb 2025 16:26:49 +0000
Message-ID: <382868.patch.6216e2a913bf@nixpkgs.nixlore.dev>
In-Reply-To: <382868@nixpkgs.nixlore.dev>
References: <382868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382868/commits/6216e2a913bff16ae1fe6b880eda11e042e26455
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 514e6213ab98d04cffca5b3a2f4856fc8ff67ecf)
---
 pkgs/by-name/rs/rspamd/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/rs/rspamd/package.nix b/pkgs/by-name/rs/rspamd/package.nix
index ea0768433325..8daf62a9368e 100644
--- a/pkgs/by-name/rs/rspamd/package.nix
+++ b/pkgs/by-name/rs/rspamd/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   doctest,
   fmt_11,
@@ -42,6 +43,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-x0Mw2ug5H6BZI6LKOjFufYzGVxZIkgxXHeIX7Emsj8A=";
   };
 
+  patches = [
+    # remove https://www.nixspam.net/ because it has been shutdown
+    (fetchpatch {
+      url = "https://github.com/rspamd/rspamd/commit/dc6e7494c2440cd6c4e474b5ee3c4fabdad1f6bf.patch";
+      hash = "sha256-7zY+l5ADLWgPTTBNG/GxX23uX2OwQ33hyzSuokTLgqc=";
+    })
+  ];
+
   hardeningEnable = [ "pie" ];
 
   nativeBuildInputs = [
