From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] nixosTests.slurm: add a failure case showing broken startup
Date: Thu, 28 Dec 2023 14:55:08 +0000
Message-ID: <277349.patch.dcf29fc73f60@nixpkgs.nixlore.dev>
In-Reply-To: <277349@nixpkgs.nixlore.dev>
References: <277349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277349/commits/dcf29fc73f6086a4f96bf2f52b15285d96ad5b89
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/slurm/test.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/tests/slurm/test.nix b/nixos/tests/slurm/test.nix
index e9cec6067952..cfaf2c83644e 100644
--- a/nixos/tests/slurm/test.nix
+++ b/nixos/tests/slurm/test.nix
@@ -146,8 +146,26 @@ in
   };
 
   testScript = ''
+  from sys import stderr
+
   start_all()
 
+  # The automatic startup of munge, slurmd, slurmctld, and slurmdbd is mostly
+  # broken. E.g. slurmctld errors out if it can't reach slurmdbd immediately,
+  # etc. They appear to work in practice because they are restarted by systemd.
+  #
+  # We'll fix this in the later commits
+  with subtest("Demonstrate broken startup"):
+      try:
+        # Fails with `unit "slurmd.service" is inactive and there are no pending jobs'
+        submit.wait_for_unit("slurmd.service")
+      except Exception as e:
+        print(e, file=stderr)
+      else:
+        raise RuntimeError("slurmd.service no longer fails to start")
+
+      submit.fail("srun -N 3 --mpi=pmix mpitest | grep size=3")
+
   # Make sure DBD is up after DB initialzation
   with subtest("can_start_slurmdbd"):
       dbd.succeed("systemctl restart slurmdbd")
