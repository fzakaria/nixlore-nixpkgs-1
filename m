From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.collectModules: improve readability by replacing implication
Date: Tue, 31 Dec 2024 21:47:38 +0000
Message-ID: <369792.patch.e51cc8a2a6d3@nixpkgs.nixlore.dev>
In-Reply-To: <369792@nixpkgs.nixlore.dev>
References: <369792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369792/commits/e51cc8a2a6d3e8d1919ab6766b8ffd3d2a9ddbe2
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index f5b8af0e9858..79b8f25c2f43 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -364,7 +364,7 @@ let
         if class != null
         then
           m:
-            if m._class != null -> m._class == class
+            if m._class == null || m._class == class
             then m
             else
               throw "The module ${m._file or m.key} was imported into ${class} instead of ${m._class}."
