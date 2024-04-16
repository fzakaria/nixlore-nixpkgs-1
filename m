From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tests/lomiri: Add test for keyboard indicator
Date: Tue, 16 Apr 2024 19:41:34 +0000
Message-ID: <304614.patch.16cfd0ebee71@nixpkgs.nixlore.dev>
In-Reply-To: <304614@nixpkgs.nixlore.dev>
References: <304614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304614/commits/16cfd0ebee71c8c21c1c3388038b251975edcf2a
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lomiri.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index 4e400ccf121e..e1640e350cb6 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -611,11 +611,19 @@ in
           # There's a test app we could use that also displays their contents, but it's abit inconsistent.
           with subtest("ayatana indicators work"):
               mouse_click(735, 0) # the cog in the top-right, for the session indicator
-              wait_for_text(r"(Notifications|Rotation|Battery|Sound|Time|Date|System)")
+              wait_for_text(r"(Notifications|Rotation|Battery|Sound|Time|Date|System|Keyboard)")
               machine.screenshot("indicators_open")
 
               # Indicator order within the menus *should* be fixed based on per-indicator order setting
-              # Session is the one we clicked, but the last we should test (logout). Go as far left as we can test.
+              # Keyboard is the one we clicked, the last one we should test is to the left of it (logout).
+
+              with subtest("ayatana indicator keyboard works"):
+                  # We start on this, don't go right
+                  wait_for_text("English")
+                  machine.screenshot("indicators_keyboard")
+
+              # Now go as far left as we can test.
+              machine.send_key("left")
               machine.send_key("left")
               machine.send_key("left")
               machine.send_key("left")
