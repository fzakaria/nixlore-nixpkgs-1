From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icu: fix icu-config `/bin/sh` configure impurity
Date: Tue, 07 Jan 2025 21:45:12 +0000
Message-ID: <371927.patch.20998abef509@nixpkgs.nixlore.dev>
In-Reply-To: <371927@nixpkgs.nixlore.dev>
References: <371927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371927/commits/20998abef509c04e9385f47d9cdfe0cc33a97359
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

replace `/bin/sh` in the configure tests.

the icuReal derivation already does this
---
 pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix b/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix
index ff9bab6c9cee..134002567ecd 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix
@@ -36,6 +36,7 @@ let
     ];
 
     preConfigure = ''
+      sed -i -e "s|/bin/sh|${stdenv.shell}|" configure
       patchShebangs --build .
       # $(includedir) is different from $(prefix)/include due to multiple outputs
       sed -i -e 's|^\(CPPFLAGS = .*\) -I\$(prefix)/include|\1 -I$(includedir)|' config/Makefile.inc.in
