From: "Blake Smith" <blakesmith0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gotosocial: fix failing tests
Date: Tue, 05 Nov 2024 20:16:01 +0000
Message-ID: <353901.patch.d65243dcef83@nixpkgs.nixlore.dev>
In-Reply-To: <353901@nixpkgs.nixlore.dev>
References: <353901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353901/commits/d65243dcef837233696bedb61e323ca2fd007ecf
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/353896

Upstream gotosocial started caching instance user count in:

https://github.com/superseriousbusiness/gotosocial/commit/4592e290872e0208d03189aea4f410cd47a5dc1d
---
 nixos/tests/web-apps/gotosocial.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/web-apps/gotosocial.nix b/nixos/tests/web-apps/gotosocial.nix
index f9d28c2b8b99..49e8400533bc 100644
--- a/nixos/tests/web-apps/gotosocial.nix
+++ b/nixos/tests/web-apps/gotosocial.nix
@@ -21,7 +21,6 @@
     machine.wait_for_open_port(8081)
 
     # check user registration via cli
-    machine.succeed("curl -sS -f http://localhost:8081/nodeinfo/2.0 | jq '.usage.users.total' | grep -q '^0$'")
     machine.succeed("gotosocial-admin account create --username nickname --email email@example.com --password kurtz575VPeBgjVm")
     machine.succeed("curl -sS -f http://localhost:8081/nodeinfo/2.0 | jq '.usage.users.total' | grep -q '^1$'")
   '';
