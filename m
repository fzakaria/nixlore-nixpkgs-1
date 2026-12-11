From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] ttwatch: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:14:50 +0000
Message-ID: <600997.patch.782d36fef649@nixpkgs.nixlore.dev>
In-Reply-To: <600997@nixpkgs.nixlore.dev>
References: <600997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600997/commits/782d36fef649ac2d17d2d13cc4681c9deda356d3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttwatch/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tt/ttwatch/package.nix b/pkgs/by-name/tt/ttwatch/package.nix
index b5447e647e2a..9fa8c9d4ebc5 100644
--- a/pkgs/by-name/tt/ttwatch/package.nix
+++ b/pkgs/by-name/tt/ttwatch/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchFromGitHub,
   cmake,
   perl,
@@ -23,12 +24,16 @@ stdenv.mkDerivation {
     sha256 = "0yd2hs9d03gfvwm1vywpg2qga6x5c74zrj665wf9aa8gmn96hv8r";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     perl
     pkg-config
   ];
   buildInputs = [
+    bashNonInteractive # Shebang of ttbin2mysports
     openssl
     curl
     libusb1
