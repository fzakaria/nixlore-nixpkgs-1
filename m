From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nixosTests.slurm: restart all of slurmd-s in parallel
Date: Thu, 16 Nov 2023 18:28:19 +0000
Message-ID: <267936.patch.c26869338690@nixpkgs.nixlore.dev>
In-Reply-To: <267936@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936/commits/c2686933869088f40e7f60b8fc577f57683e1dc5
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/slurm.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/slurm.nix b/nixos/tests/slurm.nix
index 8d28d6db766a..2a59a574a479 100644
--- a/nixos/tests/slurm.nix
+++ b/nixos/tests/slurm.nix
@@ -155,6 +155,8 @@ in {
   with subtest("can_start_slurmd"):
       for node in [node1, node2, node3]:
           node.succeed("systemctl restart slurmd.service")
+
+      for node in [node1, node2, node3]:
           node.wait_for_unit("slurmd")
 
   # Test that the cluster works and can distribute jobs;
