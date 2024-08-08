From: "Bojun Ren" <bj.ren.coding@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gn: install gn-mode.el as well
Date: Thu, 08 Aug 2024 16:45:01 +0000
Message-ID: <333261.patch.aa1eec6941d7@nixpkgs.nixlore.dev>
In-Reply-To: <333261@nixpkgs.nixlore.dev>
References: <333261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333261/commits/aa1eec6941d7bf7a981611b9617e91a0d387cee8
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just like the cmake package installs cmake-mode.el.
---
 pkgs/development/tools/build-managers/gn/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/build-managers/gn/generic.nix b/pkgs/development/tools/build-managers/gn/generic.nix
index fe74486ccfaa..cc4fd747ccad 100644
--- a/pkgs/development/tools/build-managers/gn/generic.nix
+++ b/pkgs/development/tools/build-managers/gn/generic.nix
@@ -48,6 +48,7 @@ in stdenv.mkDerivation {
 
   installPhase = ''
     install -vD out/gn "$out/bin/gn"
+    install -vD misc/emacs/gn-mode.el $out/share/emacs/site-lisp/gn-mode.el
   '';
 
   setupHook = ./setup-hook.sh;
