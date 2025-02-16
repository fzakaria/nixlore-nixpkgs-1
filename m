From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adr-tools: fix build
Date: Sun, 16 Feb 2025 11:19:06 +0000
Message-ID: <382539.patch.c20ae96f3ab0@nixpkgs.nixlore.dev>
In-Reply-To: <382539@nixpkgs.nixlore.dev>
References: <382539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382539/commits/c20ae96f3ab04fdd2a60f4d245eee5a7c4cd8261
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bash` doesn't appear in the wrapper anymore, but only `bashInteractive`
---
 pkgs/by-name/ad/adr-tools/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ad/adr-tools/package.nix b/pkgs/by-name/ad/adr-tools/package.nix
index 7092ce9353ea..ac790896b397 100644
--- a/pkgs/by-name/ad/adr-tools/package.nix
+++ b/pkgs/by-name/ad/adr-tools/package.nix
@@ -72,9 +72,6 @@ stdenv.mkDerivation rec {
         gnused
       ]
     }
-    # avoid having two bash dependencies in output
-    substituteInPlace $out/bin/adr --replace-fail "${lib.getExe bash}" "${lib.getExe bashInteractive}"
-
     installShellCompletion --bash autocomplete/adr
   '';
 
