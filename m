From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/docs: fix typo
Date: Thu, 09 Jan 2025 14:46:05 +0000
Message-ID: <372394.patch.9d2d70bea2f9@nixpkgs.nixlore.dev>
In-Reply-To: <372394@nixpkgs.nixlore.dev>
References: <372394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372394/commits/9d2d70bea2f9ff86ce655dcf2a148509c5b7871d
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that string wasn't a raw string, the "\n" in the second line won't
get rendered as such, but as a space instead.
---
 nixos/lib/test-driver/src/test_driver/machine.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine.py b/nixos/lib/test-driver/src/test_driver/machine.py
index c423ad8a3fc0..1e65db76b6be 100644
--- a/nixos/lib/test-driver/src/test_driver/machine.py
+++ b/nixos/lib/test-driver/src/test_driver/machine.py
@@ -726,7 +726,7 @@ class Machine:
             retry(tty_matches, timeout)
 
     def send_chars(self, chars: str, delay: float | None = 0.01) -> None:
-        """
+        r"""
         Simulate typing a sequence of characters on the virtual keyboard,
         e.g., `send_chars("foobar\n")` will type the string `foobar`
         followed by the Enter key.
