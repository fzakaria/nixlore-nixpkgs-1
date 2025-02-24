From: "Tert0" <tert0byte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/dnsdist: fix dnscrypt test
Date: Mon, 24 Feb 2025 22:55:25 +0000
Message-ID: <384884.patch.3b1a5a3938bf@nixpkgs.nixlore.dev>
In-Reply-To: <384884@nixpkgs.nixlore.dev>
References: <384884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384884/commits/3b1a5a3938bf9ea073210c635d99474ed0832cee
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/dnsdist.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/dnsdist.nix b/nixos/tests/dnsdist.nix
index 539d8d6c4008..e345a6157ea0 100644
--- a/nixos/tests/dnsdist.nix
+++ b/nixos/tests/dnsdist.nix
@@ -92,10 +92,11 @@ in
           almost_expiration = server.succeed("date --date '14min'").strip()
 
       with subtest("The DNSCrypt client can connect to the server"):
-          client.wait_until_succeeds("journalctl -u dnscrypt-proxy2 --grep '\[server\] OK'")
+          client.wait_until_succeeds("journalctl -u dnscrypt-proxy2 --grep '\\[server\\] OK'")
 
       with subtest("DNS queries over UDP are working"):
           client.wait_for_open_port(53)
+          client.wait_until_succeeds("host -U 192.168.0.1", timeout=60)
           client.succeed("host -U 192.168.0.1 | grep -qF ns.example.org")
 
       with subtest("DNS queries over TCP are working"):
