From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/step-ca: Added test case for finding package version in journald logs
Date: Sat, 18 May 2024 10:05:54 +0000
Message-ID: <312626.patch.52743c88f5af@nixpkgs.nixlore.dev>
In-Reply-To: <312626@nixpkgs.nixlore.dev>
References: <312626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312626/commits/52743c88f5af69d2f64a5de6c7144a2aae76098b
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/step-ca.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/step-ca.nix b/nixos/tests/step-ca.nix
index a855b590232d..e46b64541acb 100644
--- a/nixos/tests/step-ca.nix
+++ b/nixos/tests/step-ca.nix
@@ -71,6 +71,8 @@ import ./make-test-python.nix ({ pkgs, ... }:
       ''
         catester.start()
         caserver.wait_for_unit("step-ca.service")
+        caserver.succeed("journalctl -o cat -u step-ca.service | grep '${pkgs.step-ca.version}'")
+
         caclient.wait_for_unit("acme-finished-caclient.target")
         catester.succeed("curl https://caclient/ | grep \"Welcome to nginx!\"")
       '';
