From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fatrop: 0.0.3 -> 0.0.4
Date: Mon, 02 Sep 2024 20:54:38 +0000
Message-ID: <339110.patch.2f34e5e90969@nixpkgs.nixlore.dev>
In-Reply-To: <339110@nixpkgs.nixlore.dev>
References: <339110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339110/commits/2f34e5e90969a39fd1c492c22383120e46ea9015
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fatrop/package.nix | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/fa/fatrop/package.nix b/pkgs/by-name/fa/fatrop/package.nix
index bbdaf74fe1b7..f3c4b8606dee 100644
--- a/pkgs/by-name/fa/fatrop/package.nix
+++ b/pkgs/by-name/fa/fatrop/package.nix
@@ -2,7 +2,6 @@
   blasfeo,
   cmake,
   fetchFromGitHub,
-  fetchpatch,
   lib,
   llvmPackages,
   python3Packages,
@@ -12,29 +11,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fatrop";
-  version = "0.0.3";
+  version = "0.0.4";
 
   src = fetchFromGitHub {
     owner = "meco-group";
     repo = "fatrop";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-vCGix3qYQR9bY9GoIyBMrTNvsMgt0h7TZUye6wlH9H8=";
+    hash = "sha256-XVOS9L2vQeFkPXZieX1ZJiVagR0f2BtiRmSDPB9LQeI=";
   };
 
-  patches = lib.optionals pythonSupport [
-    # fix python packaging
-    # ref. https://github.com/meco-group/fatrop/pull/17
-    # this was merged upstream and can be removed on next release
-    (fetchpatch {
-      url = "https://github.com/meco-group/fatrop/pull/17/commits/22e33c216e47df90dc060686d7d1806233642249.patch";
-      hash = "sha256-0/uSHAXVzXVyR+kklQGvraLA6sJbHzUcAp3eEHQK068=";
-    })
-    (fetchpatch {
-      url = "https://github.com/meco-group/fatrop/pull/17/commits/0c03fd9fec95de42976fed1770a15081d0874ee2.patch";
-      hash = "sha256-FenQ05rqn9EbU0wDVQQ1OFxSXj1fL/rOFKOcP8t1NwY=";
-    })
-  ];
-
   nativeBuildInputs = [ cmake ];
   buildInputs =
     [ blasfeo ]
