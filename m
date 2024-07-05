From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests/lomiri: Fix OCR detection
Date: Fri, 05 Jul 2024 07:09:27 +0000
Message-ID: <324751.patch.6a83f618e098@nixpkgs.nixlore.dev>
In-Reply-To: <324751@nixpkgs.nixlore.dev>
References: <324751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324751/commits/6a83f618e098d9801543b0ae5c1de018b047b34f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ad6c2fc76f3caec7530757e3daf2db86bfe6e050)
---
 nixos/tests/lomiri.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index d1fbab7aba08..35e8dcf52b72 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -282,6 +282,7 @@ in {
         # Testing any more would require more applications & setup, the fact that it's already being attempted is a good sign
         machine.send_key("esc")
 
+        machine.sleep(2) # sleep a tiny bit so morph can close & the focus can return to LSS
         machine.send_key("alt-f4")
 
     # The ayatana indicators are an important part of the experience, and they hold the only graphical way of exiting the session.
