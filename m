From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] nixosTests.slurm: fix nearly-unattended initialization
Date: Thu, 16 Nov 2023 18:28:18 +0000
Message-ID: <267936.patch.896e0ac24466@nixpkgs.nixlore.dev>
In-Reply-To: <267936@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936/commits/896e0ac244668ac6fb3da3fe0154b517634b2a36
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, for example, slurmctld could start before slurmdbd,
fail to connect to it, and exit, and we would not notice,
because we would manually restart it anyway

We still have to wait for dbd manually since they're on different nodes
---
 nixos/tests/slurm.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/slurm.nix b/nixos/tests/slurm.nix
index ce4ce5c3e3f1..8d28d6db766a 100644
--- a/nixos/tests/slurm.nix
+++ b/nixos/tests/slurm.nix
@@ -126,6 +126,9 @@ in {
 
   testScript =
   ''
+  # There's currently no way for slurmdbd to signal its readyness to slurmctld.
+  # If slurmctld happens to start before slurmdbd, it errors out.
+  dbd.wait_for_unit("slurmdbd.service")
   control.wait_for_unit("slurmctld.service")
   submit.wait_for_unit("network-online.target")
 
