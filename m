From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] maintainers/scripts/sha-to-sri: minor efficiency improvement of the `Nix32` decoder
Date: Fri, 13 Sep 2024 10:19:03 +0000
Message-ID: <341551.patch.9259479c421e@nixpkgs.nixlore.dev>
In-Reply-To: <341551@nixpkgs.nixlore.dev>
References: <341551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341551/commits/9259479c421ede2348d756f739b5690578ad4a38
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/sha-to-sri.py | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/maintainers/scripts/sha-to-sri.py b/maintainers/scripts/sha-to-sri.py
index e31091242341..971c24fe1fff 100755
--- a/maintainers/scripts/sha-to-sri.py
+++ b/maintainers/scripts/sha-to-sri.py
@@ -59,8 +59,7 @@ class Nix32(Encoding):
 
     def decode(self, s: str):
         assert len(s) == self.length
-        out = [0 for _ in range(self.n)]
-        # TODO: Do better than a list of byte-sized ints
+        out = bytearray(self.n)
 
         for n, c in enumerate(reversed(s)):
             digit = self.inverted[c]
