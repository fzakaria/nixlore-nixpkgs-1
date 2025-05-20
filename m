From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/vector: Update dnstap test to start network service
Date: Tue, 20 May 2025 19:54:29 +0000
Message-ID: <409169.patch.f243ea59d9e4@nixpkgs.nixlore.dev>
In-Reply-To: <409169@nixpkgs.nixlore.dev>
References: <409169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409169/commits/f243ea59d9e4711a90df773f6e4da1ff49bc02a4
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/vector/dnstap.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/vector/dnstap.nix b/nixos/tests/vector/dnstap.nix
index 935ea757e107..ec20ce1f6a1d 100644
--- a/nixos/tests/vector/dnstap.nix
+++ b/nixos/tests/vector/dnstap.nix
@@ -114,6 +114,7 @@ import ../make-test-python.nix (
       unbound.wait_for_file("${dnstapSocket}")
       unbound.succeed("test 770 -eq $(stat -c '%a' ${dnstapSocket})")
 
+      dnsclient.systemctl("start network-online.target")
       dnsclient.wait_for_unit("network-online.target")
       dnsclient.succeed(
         "dig @unbound test.local"
