From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] beluga: fix build failure by yojson v3
Date: Sat, 14 Jun 2025 01:10:17 +0000
Message-ID: <416568.patch.896a4b73b508@nixpkgs.nixlore.dev>
In-Reply-To: <416568@nixpkgs.nixlore.dev>
References: <416568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416568/commits/896a4b73b508c584ab786200f2677baeafbe4a46
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beluga/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/be/beluga/package.nix b/pkgs/by-name/be/beluga/package.nix
index 5b276d278aa8..3c56b5db7685 100644
--- a/pkgs/by-name/be/beluga/package.nix
+++ b/pkgs/by-name/be/beluga/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   ocamlPackages,
 }:
 
@@ -31,6 +32,14 @@ ocamlPackages.buildDunePackage rec {
 
   doCheck = true;
 
+  patches = [
+    (fetchpatch {
+      name = "fix-yojson-v3.patch";
+      url = "https://github.com/Beluga-lang/Beluga/commit/6255f51a1fd0c33545483500ca8a5e1592c1aeae.patch";
+      hash = "sha256-Sta8uPp2c++WBtfHmWOsu6ndbQmnvrw1KiUoNAUK/Fw=";
+    })
+  ];
+
   postInstall = ''
     mkdir -p $out/share/emacs/site-lisp/beluga/
     cp -r tools/beluga-mode.el $out/share/emacs/site-lisp/beluga
