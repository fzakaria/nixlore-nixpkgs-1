From: "Picnoir" <picnoir@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/pleroma: fix DB provision race condition
Date: Thu, 09 Jan 2025 10:00:11 +0000
Message-ID: <372324.patch.6d892712cfab@nixpkgs.nixlore.dev>
In-Reply-To: <372324@nixpkgs.nixlore.dev>
References: <372324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372324/commits/6d892712cfab0bd59ff82d1491ee7b53f27e4a02
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We originally used a systemd preStart command to provision the DB. We
recently extracted this to a proper systemd unit (to go around the
timeout issue). This created a race condition in the VM test.

Restarting explicitely the db provision unit to make sure the
migrations are applied.
---
 nixos/tests/pleroma.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/pleroma.nix b/nixos/tests/pleroma.nix
index 79746678206b..fa5f88068719 100644
--- a/nixos/tests/pleroma.nix
+++ b/nixos/tests/pleroma.nix
@@ -271,6 +271,7 @@ import ./make-test-python.nix (
         pleroma.succeed("provision-db")
         pleroma.wait_for_file("/var/lib/pleroma")
         pleroma.succeed("provision-secrets")
+        pleroma.systemctl("restart pleroma-migrations.service")
         pleroma.systemctl("restart pleroma.service")
         pleroma.wait_for_unit("pleroma.service")
         pleroma.succeed("provision-user")
