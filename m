From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/22] sbsigntool: add fedora patch to revert engine support
Date: Thu, 10 Dec 2026 21:06:17 +0000
Message-ID: <600497.patch.4eb146ea5e17@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/4eb146ea5e1763de54bbcfb5211ad1298399d594
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

engines are removed in openssl 4, so the apis to handle them don't exist
anymore. most of the rest of sbsigntool's functionality is still around
with this, using the more modern apis.
---
 pkgs/by-name/sb/sbsigntool/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sb/sbsigntool/package.nix b/pkgs/by-name/sb/sbsigntool/package.nix
index 03107b8a27bd..da7597c3a2cd 100644
--- a/pkgs/by-name/sb/sbsigntool/package.nix
+++ b/pkgs/by-name/sb/sbsigntool/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchgit,
+  fetchpatch,
   autoconf,
   automake,
   pkg-config,
@@ -27,7 +28,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-5DInWgl1gThjjfGOsts1H1s1GbMCkd0gjbmG3gA3Fhg=";
   };
 
-  patches = [ ./autoconf.patch ];
+  patches = [
+    ./autoconf.patch
+    # engines are removed in openssl 4.
+    (fetchpatch {
+      name = "revert-engine-support.patch";
+      url = "https://src.fedoraproject.org/rpms/sbsigntools/raw/a915f6a1d3349412fe604a8acc666a0234deac21/f/sbsigntools-no-openssl-engines.patch";
+      hash = "sha256-aphF8kP+a+85GKFCiYeRmJDPf+fvg5TZVYSI9V5vTO8=";
+    })
+  ];
 
   prePatch = "patchShebangs .";
 
