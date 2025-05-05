From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.openssh: use true instead of echo
Date: Mon, 05 May 2025 09:14:13 +0000
Message-ID: <404319.patch.9a6a182fd7b8@nixpkgs.nixlore.dev>
In-Reply-To: <404319@nixpkgs.nixlore.dev>
References: <404319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404319/commits/9a6a182fd7b813460183d030a82b86fda5dd1461
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/openssh.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index b99e3012f7e0..05e2d9dc1f68 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -296,7 +296,7 @@ import ./make-test-python.nix (
 
               client.wait_for_unit("network.target")
               client.succeed(
-                  "ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no server 'echo hello world' >&2",
+                  "ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no server true",
                   timeout=30
               )
               client.succeed(
@@ -305,7 +305,7 @@ import ./make-test-python.nix (
               )
 
               client.succeed(
-                  "ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no server-lazy 'echo hello world' >&2",
+                  "ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no server-lazy true",
                   timeout=30
               )
               client.succeed(
