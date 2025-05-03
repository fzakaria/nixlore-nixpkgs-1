From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/ntpd-rs: tests: Verify that server/pool has been written to ntpd-rs.toml file
Date: Sat, 03 May 2025 12:07:49 +0000
Message-ID: <403903.patch.6c73e41ae3d0@nixpkgs.nixlore.dev>
In-Reply-To: <403903@nixpkgs.nixlore.dev>
References: <403903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403903/commits/6c73e41ae3d004402b3c29266124c35d0e7a77bb
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ntpd-rs.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/ntpd-rs.nix b/nixos/tests/ntpd-rs.nix
index 1a85e75916e6..9459a9f4ac51 100644
--- a/nixos/tests/ntpd-rs.nix
+++ b/nixos/tests/ntpd-rs.nix
@@ -69,6 +69,9 @@ import ./make-test-python.nix (
 
         client.succeed("ntp-ctl status | grep server:123")
         server.succeed("ntp-ctl status | grep '\[::\]:123'")
+
+        client.succeed("grep '^mode = \"server\"' $(systemctl status ntpd-rs | grep -oE '/nix/store[^ ]*ntpd-rs.toml')")
+        server.succeed("grep '^mode = \"pool\"' $(systemctl status ntpd-rs | grep -oE '/nix/store[^ ]*ntpd-rs.toml')")
       '';
   }
 )
