From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/ntpd-rs: tests: Test outputs of `ntp-ctl status`
Date: Sat, 03 May 2025 12:07:46 +0000
Message-ID: <403903.patch.d28bf5e58927@nixpkgs.nixlore.dev>
In-Reply-To: <403903@nixpkgs.nixlore.dev>
References: <403903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403903/commits/d28bf5e58927834370f7e7e994cbbd18a530d400
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ntpd-rs.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/ntpd-rs.nix b/nixos/tests/ntpd-rs.nix
index 2907c7558324..665708e76765 100644
--- a/nixos/tests/ntpd-rs.nix
+++ b/nixos/tests/ntpd-rs.nix
@@ -50,6 +50,9 @@ import ./make-test-python.nix (
           machine.succeed('systemctl is-active ntpd-rs.service')
           machine.succeed('systemctl is-active ntpd-rs-metrics.service')
           machine.succeed('curl http://localhost:9975/metrics | grep ntp_uptime_seconds')
+
+        client.succeed("ntp-ctl status | grep server:123")
+        server.succeed("ntp-ctl status | grep '\[::\]:123'")
       '';
   }
 )
