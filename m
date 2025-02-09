From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] nixos/tests/incus: extend check timeouts
Date: Sun, 09 Feb 2025 22:27:15 +0000
Message-ID: <380742.patch.79a25a92f80c@nixpkgs.nixlore.dev>
In-Reply-To: <380742@nixpkgs.nixlore.dev>
References: <380742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380742/commits/79a25a92f80c87bdee544521caa3d05ef5bfaa8e
X-GitHub-Login: AaronVerDow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 272fb5babf63d95410023cf6cd214123138c77cb)
---
 nixos/tests/incus/incus-tests.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/incus/incus-tests.nix b/nixos/tests/incus/incus-tests.nix
index 3e16607e5511..bcd67bb1008b 100644
--- a/nixos/tests/incus/incus-tests.nix
+++ b/nixos/tests/incus/incus-tests.nix
@@ -244,22 +244,22 @@ import ../make-test-python.nix (
 
             with subtest("container CPU limits can be managed"):
                 set_config(f"container-{variant}1", "limits.cpu 1", restart=True)
-                wait_incus_exec_success(f"container-{variant}1", "nproc | grep '^1$'", timeout=15)
+                wait_incus_exec_success(f"container-{variant}1", "nproc | grep '^1$'", timeout=90)
 
 
             with subtest("container CPU limits can be hotplug changed"):
                 set_config(f"container-{variant}1", "limits.cpu 2")
-                wait_incus_exec_success(f"container-{variant}1", "nproc | grep '^2$'", timeout=15)
+                wait_incus_exec_success(f"container-{variant}1", "nproc | grep '^2$'", timeout=90)
 
 
             with subtest("container memory limits can be managed"):
                 set_config(f"container-{variant}1", "limits.memory 128MB", restart=True)
-                wait_incus_exec_success(f"container-{variant}1", "grep 'MemTotal:[[:space:]]*125000 kB' /proc/meminfo", timeout=15)
+                wait_incus_exec_success(f"container-{variant}1", "grep 'MemTotal:[[:space:]]*125000 kB' /proc/meminfo", timeout=90)
 
 
             with subtest("container memory limits can be hotplug changed"):
                 set_config(f"container-{variant}1", "limits.memory 256MB")
-                wait_incus_exec_success(f"container-{variant}1", "grep 'MemTotal:[[:space:]]*250000 kB' /proc/meminfo", timeout=15)
+                wait_incus_exec_success(f"container-{variant}1", "grep 'MemTotal:[[:space:]]*250000 kB' /proc/meminfo", timeout=90)
 
 
             with subtest("container software tpm can be configured"):
@@ -373,7 +373,7 @@ import ../make-test-python.nix (
 
             with subtest("virtual-machine CPU limits can be hotplug changed"):
                 set_config(f"vm-{variant}1", "limits.cpu 2")
-                wait_incus_exec_success(f"vm-{variant}1", "nproc | grep '^2$'", timeout=15)
+                wait_incus_exec_success(f"vm-{variant}1", "nproc | grep '^2$'", timeout=90)
 
 
             with subtest("virtual-machine can successfully restart"):
