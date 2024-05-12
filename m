From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/knot: wait for successful zone transfers
Date: Sun, 12 May 2024 14:44:56 +0000
Message-ID: <311085.patch.c1b293ca0c77@nixpkgs.nixlore.dev>
In-Reply-To: <311085@nixpkgs.nixlore.dev>
References: <311085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311085/commits/c1b293ca0c770f3a422402093da5a7b9cc44d2aa
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending on the startup order of the two machines it might take a few
moments to get both zones transfered, which can lead to SERVFAIL
responses on busy machines.
---
 nixos/tests/knot.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/knot.nix b/nixos/tests/knot.nix
index eec94a22f2fa..4441fed6ef50 100644
--- a/nixos/tests/knot.nix
+++ b/nixos/tests/knot.nix
@@ -190,6 +190,10 @@ in {
     primary.wait_for_unit("knot.service")
     secondary.wait_for_unit("knot.service")
 
+    for zone in ("example.com.", "sub.example.com."):
+        secondary.wait_until_succeeds(
+          f"knotc zone-status {zone} | grep -q 'serial: 2019031302'"
+        )
 
     def test(host, query_type, query, pattern):
         out = client.succeed(f"khost -t {query_type} {query} {host}").strip()
