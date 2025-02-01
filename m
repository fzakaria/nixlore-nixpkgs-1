From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/zenoh: fix test
Date: Sat, 01 Feb 2025 10:54:44 +0000
Message-ID: <378511.patch.84c1c36a37bb@nixpkgs.nixlore.dev>
In-Reply-To: <378511@nixpkgs.nixlore.dev>
References: <378511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378511/commits/84c1c36a37bb7d186571a3366b3878615a0c74cc
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid timing issues by starting the router first
---
 nixos/tests/zenohd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/zenohd.nix b/nixos/tests/zenohd.nix
index 7d99460d6ade..0aeca6b61818 100644
--- a/nixos/tests/zenohd.nix
+++ b/nixos/tests/zenohd.nix
@@ -82,7 +82,6 @@ import ./make-test-python.nix (
     };
 
     testScript = ''
-      start_all()
       router.wait_for_unit("zenohd.service")
       client.wait_for_unit("multi-user.target")
 
