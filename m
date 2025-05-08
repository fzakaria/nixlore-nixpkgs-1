From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] systemd-initrd: add test to ensure that the permissions on the systemd generators are correct
Date: Thu, 08 May 2025 14:26:39 +0000
Message-ID: <405267.patch.49373c27c7cd@nixpkgs.nixlore.dev>
In-Reply-To: <405267@nixpkgs.nixlore.dev>
References: <405267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405267/commits/49373c27c7cde70c8b4e3d51ddee74b232677483
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 01b589a7f89d204518ebfc09e07d6161e7739617)
---
 nixos/tests/systemd-initrd-simple.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/systemd-initrd-simple.nix b/nixos/tests/systemd-initrd-simple.nix
index 7a379404bbc2..646eb9e0ac2c 100644
--- a/nixos/tests/systemd-initrd-simple.nix
+++ b/nixos/tests/systemd-initrd-simple.nix
@@ -50,6 +50,9 @@ import ./make-test-python.nix (
           newAvail = machine.succeed("df --output=avail / | sed 1d")
 
           assert int(oldAvail) < int(newAvail), "File system did not grow"
+
+      with subtest("no warnings from systemd about write permissions"):
+          machine.fail("journalctl -b 0 | grep 'is marked world-writable, which is a security risk as it is executed with privileges'")
     '';
   }
 )
