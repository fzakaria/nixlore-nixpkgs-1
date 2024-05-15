From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] floorp: build with private components, update license
Date: Wed, 15 May 2024 12:01:55 +0000
Message-ID: <311924.patch.d8607a96b350@nixpkgs.nixlore.dev>
In-Reply-To: <311924@nixpkgs.nixlore.dev>
References: <311924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311924/commits/d8607a96b350b4043f0c71d2d22060b1417d1a6c
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/Floorp-Projects/Floorp-private-components/blob/main/LICENSE
---
 pkgs/applications/networking/browsers/floorp/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
index aa67b61cf7e4..877fba9e1443 100644
--- a/pkgs/applications/networking/browsers/floorp/default.nix
+++ b/pkgs/applications/networking/browsers/floorp/default.nix
@@ -29,6 +29,7 @@
     "--with-app-name=${pname}"
     "--with-app-basename=${applicationName}"
     "--with-unsigned-addon-scopes=app,system"
+    "--enable-private-components"
   ];
 
   updateScript = ./update.sh;
@@ -42,7 +43,7 @@
     broken = stdenv.buildPlatform.is32bit; # since Firefox 60, build on 32-bit platforms fails with "out of memory".
                                            # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
     maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
-    license = lib.licenses.mpl20;
+    license = [ lib.licenses.mpl20 lib.licenses.unfreeRedistributable ];
     mainProgram = "floorp";
   };
   tests = [ nixosTests.floorp ];
