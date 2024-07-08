From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tests/lomiri: Drop OCR for starter content
Date: Mon, 08 Jul 2024 20:17:05 +0000
Message-ID: <325639.patch.6e42f74cf95e@nixpkgs.nixlore.dev>
In-Reply-To: <325639@nixpkgs.nixlore.dev>
References: <325639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325639/commits/6e42f74cf95e19fc8426b8b95e42653265f036e3
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has started to take 10 minutes to get a match, and we open the starter more than once.

Let's just drop this check, ydotool helps alot with getting it open more reliably.
---
 nixos/tests/lomiri.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index 912f4564ef7b..5236a5dafbe5 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -174,9 +174,6 @@ in {
         # Using the keybind has a chance of instantly closing the menu again? Just click the button
         mouse_click(20, 30)
 
-        # Look for Search box & GUI-less content-hub examples, highest chances of avoiding false positives
-        machine.wait_for_text(r"(Search|Export|Import|Share)")
-
     start_all()
     machine.wait_for_unit("multi-user.target")
 
