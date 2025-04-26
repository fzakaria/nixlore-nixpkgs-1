From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/tests/incus: fix user feature
Date: Sat, 26 Apr 2025 03:51:10 +0000
Message-ID: <401937.patch.6aa913f085a5@nixpkgs.nixlore.dev>
In-Reply-To: <401937@nixpkgs.nixlore.dev>
References: <401937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401937/commits/6aa913f085a5d13546b6731d9852ac4ca392cdb4
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/incus/incus-tests.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/incus/incus-tests.nix b/nixos/tests/incus/incus-tests.nix
index 619a40a25b72..efc1554f25a6 100644
--- a/nixos/tests/incus/incus-tests.nix
+++ b/nixos/tests/incus/incus-tests.nix
@@ -202,8 +202,8 @@ in
               server.succeed("incus project show user-1000")
               # users shouldn't be able to list storage pools
               server.fail("su - testuser bash -c 'incus storage list'")
-
-
+              # user can create an instance
+              server.succeed("su - testuser bash -c 'incus create --empty'")
         ''
     + instanceScript;
 }
