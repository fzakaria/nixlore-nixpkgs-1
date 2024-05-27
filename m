From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] nixosTests.gnome-extensions: `ENABLED` and `DISABLED` states are renamed
Date: Mon, 27 May 2024 11:30:14 +0000
Message-ID: <315062.patch.2779ce95cdd2@nixpkgs.nixlore.dev>
In-Reply-To: <315062@nixpkgs.nixlore.dev>
References: <315062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315062/commits/2779ce95cdd28b546c9a4420fabbd58b0cccaa75
X-GitHub-Login: mradalbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-shell/-/commit/01e9724d75a273ca43a7c268302d6c3802c8f850
Fix the test failure caused by the renaming of the states name from `ENABLED`, `DISABLED` to `ACTIVE` and `INACTIVE`

(cherry picked from commit b2069e7fc72f542f65e2b8802b26fffffff5de69)
---
 nixos/tests/gnome-extensions.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/gnome-extensions.nix b/nixos/tests/gnome-extensions.nix
index b2b54e4b13a1..332cf44b0ed4 100644
--- a/nixos/tests/gnome-extensions.nix
+++ b/nixos/tests/gnome-extensions.nix
@@ -137,11 +137,11 @@ import ./make-test-python.nix (
             # Enable and optionally disable
 
             machine.succeed(f"${run "gnome-extensions enable {extension}"}")
-            checkState("ENABLED", extension)
+            checkState("ACTIVE", extension)
 
             if disable:
                 machine.succeed(f"${run "gnome-extensions disable {extension}"}")
-                checkState("DISABLED", extension)
+                checkState("INACTIVE", extension)
     ''
     + lib.concatLines (map (e: ''checkExtension("${e}", False)'') alwaysOnExtensions)
     + lib.concatLines (map (e: ''checkExtension("${e}", True)'') testExtensions)
