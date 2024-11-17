From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixosTests.systemd-journal-gateway: fix permissions on files under /run/secrets
Date: Sun, 17 Nov 2024 21:59:48 +0000
Message-ID: <356818.patch.46add74525ed@nixpkgs.nixlore.dev>
In-Reply-To: <356818@nixpkgs.nixlore.dev>
References: <356818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356818/commits/46add74525ed6f72eebffb14eeedbe1d85834672
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd-journal-gateway.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/systemd-journal-gateway.nix b/nixos/tests/systemd-journal-gateway.nix
index 1b7428590a4a..6ae009f5362c 100644
--- a/nixos/tests/systemd-journal-gateway.nix
+++ b/nixos/tests/systemd-journal-gateway.nix
@@ -47,7 +47,7 @@ import ./make-test-python.nix (
 
       def copy_pem(file: str):
         machine.copy_from_host(source=f"{tmpdir}/{file}", target=f"/run/secrets/{file}")
-        machine.succeed(f"chmod 644 /run/secrets/{file}")
+        machine.succeed(f"chmod 600 /run/secrets/{file} && chown systemd-journal-gateway /run/secrets/{file}")
 
       with subtest("Copying keys and certificates"):
         machine.succeed("mkdir -p /run/secrets/{client,server}")
