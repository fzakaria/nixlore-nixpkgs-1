From: "TakodaS" <austen.bolitho@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/headscale: test dns records config
Date: Mon, 24 Feb 2025 12:22:06 +0000
Message-ID: <384749.patch.ce6c940c90a2@nixpkgs.nixlore.dev>
In-Reply-To: <384749@nixpkgs.nixlore.dev>
References: <384749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384749/commits/ce6c940c90a2886f0dbabaecc4b892762fd91c9a
X-GitHub-Login: TakodaS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/headscale.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/tests/headscale.nix b/nixos/tests/headscale.nix
index a4368838e87a..7dc93870e0b3 100644
--- a/nixos/tests/headscale.nix
+++ b/nixos/tests/headscale.nix
@@ -45,6 +45,13 @@ in
               };
               dns = {
                 base_domain = "tailnet";
+                extra_records = [
+                  {
+                    name = "foo.bar";
+                    type = "A";
+                    value = "100.64.0.2";
+                  }
+                ];
                 override_local_dns = false;
               };
             };
@@ -90,5 +97,6 @@ in
     # Check that they are reachable from the tailnet
     peer1.wait_until_succeeds("tailscale ping peer2")
     peer2.wait_until_succeeds("tailscale ping peer1.tailnet")
+    assert (res := peer1.wait_until_succeeds("${lib.getExe pkgs.dig} +short foo.bar").strip()) == "100.64.0.2", f"Domain {res} did not match 100.64.0.2"
   '';
 }
