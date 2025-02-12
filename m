From: "Blake Smith" <blakesmith0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gotosocial: fix failing tests
Date: Wed, 12 Feb 2025 19:52:23 +0000
Message-ID: <381530.patch.3ed84db1d452@nixpkgs.nixlore.dev>
In-Reply-To: <381530@nixpkgs.nixlore.dev>
References: <381530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381530/commits/3ed84db1d45225965b3a8e5e576ebe8d61369770
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/353896

Upstream gotosocial started caching instance user count in:

https://github.com/superseriousbusiness/gotosocial/commit/4592e290872e0208d03189aea4f410cd47a5dc1d
(cherry picked from commit d65243dcef837233696bedb61e323ca2fd007ecf)
---
 nixos/tests/web-apps/gotosocial.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/web-apps/gotosocial.nix b/nixos/tests/web-apps/gotosocial.nix
index 1e0590791e9b..7edb04ac9df9 100644
--- a/nixos/tests/web-apps/gotosocial.nix
+++ b/nixos/tests/web-apps/gotosocial.nix
@@ -23,7 +23,6 @@
     machine.wait_for_open_port(8081)
 
     # check user registration via cli
-    machine.succeed("curl -sS -f http://localhost:8081/nodeinfo/2.0 | jq '.usage.users.total' | grep -q '^0$'")
     machine.succeed("gotosocial-admin account create --username nickname --email email@example.com --password kurtz575VPeBgjVm")
     machine.succeed("curl -sS -f http://localhost:8081/nodeinfo/2.0 | jq '.usage.users.total' | grep -q '^1$'")
   '';
