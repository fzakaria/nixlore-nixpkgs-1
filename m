From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/quorum: fix test
Date: Wed, 11 Sep 2024 10:51:40 +0000
Message-ID: <341181.patch.7fb51e54e81f@nixpkgs.nixlore.dev>
In-Reply-To: <341181@nixpkgs.nixlore.dev>
References: <341181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341181/commits/7fb51e54e81fba61c71a0f47252f08b0f03d82ee
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add `services.quorum.genesis.config.homesteadBlock = 1`.
Without it test fails with error:
'quorum-pre-start[822]: Fatal: Failed to write genesis block:
unsupported fork ordering: homesteadBlock not enabled, but eip150Block
enabled at 1'
---
 nixos/tests/quorum.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/quorum.nix b/nixos/tests/quorum.nix
index 31669eb7fc38..dd0d1540e845 100644
--- a/nixos/tests/quorum.nix
+++ b/nixos/tests/quorum.nix
@@ -62,6 +62,7 @@ in
               "0x0000000000000000000000000000000000000000000000000000000000000000";
             eip155Block = 1;
             eip158Block = 1;
+            homesteadBlock = 1;
             isQuorum = true;
             istanbul = {
               epoch = 30000;
