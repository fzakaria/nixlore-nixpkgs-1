From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.lomiri-calculator-app: Optimise for OfBorg
Date: Sat, 24 May 2025 20:46:54 +0000
Message-ID: <410621.patch.6ea4d5c3d503@nixpkgs.nixlore.dev>
In-Reply-To: <410621@nixpkgs.nixlore.dev>
References: <410621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410621/commits/6ea4d5c3d5039db159a6f1390ceaaf600ee06eeb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add long sleep before sending math question, to give math library time to load

  Ideally, we would modify the app to emit a log message when it's actually ready to accept math questions?

(cherry picked from commit e8a105385785cb075d284d6cbf2af9ae9cf6d539)
---
 nixos/tests/lomiri-calculator-app.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/lomiri-calculator-app.nix b/nixos/tests/lomiri-calculator-app.nix
index 5eb26beef2bb..6fde2aaf4e34 100644
--- a/nixos/tests/lomiri-calculator-app.nix
+++ b/nixos/tests/lomiri-calculator-app.nix
@@ -43,6 +43,12 @@
         machine.screenshot("lomiri-calculator")
 
     with subtest("lomiri calculator works"):
+        # Seems like on slower hardware, we might be using the app too quickly after its startup, with the math library
+        # not being set up properly yet:
+        # qml: [LOG]: Unable to calculate formula : "22*16", math.js: TypeError: Cannot call method 'evaluate' of null
+        # OfBorg aarch64 CI is *incredibly slow*, hence the long duration.
+        machine.sleep(60)
+
         machine.send_key("tab") # Fix focus
 
         machine.send_chars("22*16\n")
