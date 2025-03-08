From: "Norma" <nta@refint.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests/shadps4: fix colors, increase memory
Date: Sat, 08 Mar 2025 19:17:54 +0000
Message-ID: <388273.patch.01ce340a5466@nixpkgs.nixlore.dev>
In-Reply-To: <388273@nixpkgs.nixlore.dev>
References: <388273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388273/commits/01ce340a5466734482730085b387bfd7ca1a9d9b
X-GitHub-Login: nta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shadps4's default color theme got updated, and it became more accurate so the openorbis .png color now matches with the output
---
 nixos/tests/shadps4.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/shadps4.nix b/nixos/tests/shadps4.nix
index dafe3553e9c5..a41f952d6cb8 100644
--- a/nixos/tests/shadps4.nix
+++ b/nixos/tests/shadps4.nix
@@ -42,6 +42,8 @@
           TRACY_NO_INVARIANT_CHECK = "1";
         };
       };
+
+      virtualisation.memorySize = 2048;
     };
 
   enableOCR = true;
@@ -51,8 +53,8 @@
     import tempfile
     import subprocess
 
-    selectionColor: str = "#2A82DA"
-    openorbisColor: str = "#336081"
+    selectionColor: str = "#354953"
+    openorbisColor: str = "#306082"
 
     # Based on terminal-emulators.nix' check_for_pink
     def check_for_color(color: str) -> Callable[[bool], bool]:
