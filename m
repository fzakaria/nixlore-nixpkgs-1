From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] tests/lomiri: Try to fix polkit password entry on ARM
Date: Sun, 04 Aug 2024 11:19:41 +0000
Message-ID: <332220.patch.39ca1bebb4f7@nixpkgs.nixlore.dev>
In-Reply-To: <332220@nixpkgs.nixlore.dev>
References: <332220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332220/commits/39ca1bebb4f79c3e9e13c4dfa4f3c8e0f27648b0
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully not just a placebo, but it worked on my machine.
---
 nixos/tests/lomiri.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index 5231d7879203..94f1bd032c72 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -275,7 +275,9 @@ in
                   # Just hope that it's up after a short wait
                   machine.sleep(10)
                   machine.screenshot("polkit_agent")
-                  machine.send_chars("${password}\n")
+                  machine.send_chars("${password}")
+                  machine.sleep(2) # Hopefully enough delay to make sure all the password characters have been registered? Maybe just placebo
+                  machine.send_chars("\n")
                   machine.wait_for_file("/tmp/polkit-test", 10)
 
               machine.send_key("alt-f4")
