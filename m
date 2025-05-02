From: "Paul TREHIOU" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] eden: init at 0.0.2
Date: Fri, 02 May 2025 21:45:50 +0000
Message-ID: <403752.patch.1b8a80b1df8e@nixpkgs.nixlore.dev>
In-Reply-To: <403752@nixpkgs.nixlore.dev>
References: <403752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403752/commits/1b8a80b1df8ee573fab6d411d6c5cfc75431aad5
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/yuzu/default.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  1 +
 2 files changed, 21 insertions(+)

diff --git a/pkgs/applications/emulators/yuzu/default.nix b/pkgs/applications/emulators/yuzu/default.nix
index a9a2e98ed8fd..ddb3dc92ee08 100644
--- a/pkgs/applications/emulators/yuzu/default.nix
+++ b/pkgs/applications/emulators/yuzu/default.nix
@@ -154,4 +154,24 @@
       mainProgram = "sudachi";
     }
   );
+
+  eden = callPackage ./generic.nix (
+    let
+      version = "0.0.2";
+    in
+    {
+      forkName = "eden";
+      inherit version;
+      source = fetchFromGitea {
+        domain = "git.eden-emu.dev";
+        owner = "eden-emu";
+        repo = "eden";
+        rev = "${version}-pre-alpha";
+        hash = "sha256-bf4QF0POVD8siviDxp3n4ZspRm8ETkmAx0WVrg2nyYI=";
+        fetchSubmodules = true;
+      };
+      homepage = "https://git.eden-emu.dev/eden-emu/eden/releases";
+      mainProgram = "eden";
+    }
+  );
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b4aaad80800..bd6c66b2ece9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16863,6 +16863,7 @@ with pkgs;
     citron-emu
     torzu
     sudachi
+    eden
     ;
 
   zap-chip-gui = zap-chip.override { withGui = true; };
