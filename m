From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xdg-utils: override lore for perl
Date: Sun, 24 Mar 2024 01:53:57 +0000
Message-ID: <298515.patch.6cf9a8930a0f@nixpkgs.nixlore.dev>
In-Reply-To: <298515@nixpkgs.nixlore.dev>
References: <298515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298515/commits/6cf9a8930a0f16ab1e0f5e88d3b1e1ab4baaeeef
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OSH update (and associated refactoring) in resholve seem
to have uncovered surfaced a fresh error here.
---
 pkgs/tools/X11/xdg-utils/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
index 3a45cdffe421..d033e0ecde08 100644
--- a/pkgs/tools/X11/xdg-utils/default.nix
+++ b/pkgs/tools/X11/xdg-utils/default.nix
@@ -180,6 +180,9 @@ let
         "$MV" = true;
         "$XPROP" = true;
       };
+      execer = [
+        "cannot:${perl}/bin/perl"
+      ];
       prologue = "${writeText "xdg-screensaver-prologue" ''
         export PERL5LIB=${with perlPackages; makePerlPath [ NetDBus XMLTwig XMLParser X11Protocol ]}
         export PATH=$PATH:${coreutils}/bin
