From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/vector: Delete superfluous host field from demo_logs source in Quickwit test
Date: Mon, 29 Jul 2024 19:35:20 +0000
Message-ID: <330922.patch.382f37aa4089@nixpkgs.nixlore.dev>
In-Reply-To: <330922@nixpkgs.nixlore.dev>
References: <330922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330922/commits/382f37aa4089210080021a1464ecc259f599ad7d
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/vector/syslog-quickwit.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/vector/syslog-quickwit.nix b/nixos/tests/vector/syslog-quickwit.nix
index 89c46d42ee75..cb6e04e00eae 100644
--- a/nixos/tests/vector/syslog-quickwit.nix
+++ b/nixos/tests/vector/syslog-quickwit.nix
@@ -61,6 +61,7 @@ import ../make-test-python.nix ({ lib, pkgs, ... }:
                 }
                 .scope_name = structured.msgid
                 del(.message)
+                del(.host)
                 del(.timestamp)
                 del(.service)
                 del(.source_type)
