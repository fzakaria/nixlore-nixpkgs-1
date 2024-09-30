From: "Julien Malka" <julien@malka.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inochi2d: add libGL to LD_LIBRARY_PATH
Date: Mon, 30 Sep 2024 19:08:23 +0000
Message-ID: <345579.patch.6cbf5ca06192@nixpkgs.nixlore.dev>
In-Reply-To: <345579@nixpkgs.nixlore.dev>
References: <345579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345579/commits/6cbf5ca06192afd096fe78750f2f482d90dd357c
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/inochi2d/generic.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/inochi2d/generic.nix b/pkgs/applications/misc/inochi2d/generic.nix
index 769b44204420..3e55f97f8b2d 100644
--- a/pkgs/applications/misc/inochi2d/generic.nix
+++ b/pkgs/applications/misc/inochi2d/generic.nix
@@ -14,6 +14,7 @@
   freetype,
   SDL2,
   zenity,
+  libGL,
 
   builderArgs,
 }:
@@ -126,7 +127,8 @@ buildDubPackage (
     postFixup = ''
       # Add support for `open file` dialog
       makeWrapper $out/share/${pname}/${pname} $out/bin/${pname} \
-          --prefix PATH : ${lib.makeBinPath [ zenity ]}
+          --prefix PATH : ${lib.makeBinPath [ zenity ]} \
+          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libGL ]}
     '';
 
     meta = {
