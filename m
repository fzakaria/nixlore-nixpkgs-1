From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] FIXUP: nixos/quickwit: Fix test
Date: Mon, 29 Apr 2024 18:45:18 +0000
Message-ID: <307808.patch.fbf98b974640@nixpkgs.nixlore.dev>
In-Reply-To: <307808@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808/commits/fbf98b97464045572fd53df3771414d586f91a4a
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/quickwit.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/quickwit.nix b/nixos/tests/quickwit.nix
index 4ec8421c298a..15a98159931d 100644
--- a/nixos/tests/quickwit.nix
+++ b/nixos/tests/quickwit.nix
@@ -5,8 +5,11 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     services.quickwit = {
       enable = true;
       settings = {
-        Listen = "127.0.0.1";
-        Port = 7280;
+        version = "0.7";
+        listen_address = "127.0.0.1";
+        rest = {
+          listen_port = 7280;
+        };
       };
     };
   };
