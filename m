From: "Tert0" <tert0byte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/clatd: fix network-online.target
Date: Mon, 24 Feb 2025 21:03:21 +0000
Message-ID: <384866.patch.4921e77873c5@nixpkgs.nixlore.dev>
In-Reply-To: <384866@nixpkgs.nixlore.dev>
References: <384866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384866/commits/4921e77873c57f187417437a1ad8b24337f2958a
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/clatd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/clatd.nix b/nixos/tests/clatd.nix
index d6aff7c09595..3cd026533974 100644
--- a/nixos/tests/clatd.nix
+++ b/nixos/tests/clatd.nix
@@ -227,6 +227,7 @@ import ./make-test-python.nix (
 
       # wait for all machines to start up
       for machine in client, router, server:
+        machine.start_job("network-online.target")
         machine.wait_for_unit("network-online.target")
 
       with subtest("Wait for tayga and clatd"):
