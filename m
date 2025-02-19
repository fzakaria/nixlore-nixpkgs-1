From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.technitium-dns-server: stop service from restarting
Date: Wed, 19 Feb 2025 01:27:40 +0000
Message-ID: <383225.patch.b846984e7cec@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225/commits/b846984e7cec603433422a729b517bd09662de57
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/technitium-dns-server.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/technitium-dns-server.nix b/nixos/tests/technitium-dns-server.nix
index 7ac06371ead9..a1736eba79b2 100644
--- a/nixos/tests/technitium-dns-server.nix
+++ b/nixos/tests/technitium-dns-server.nix
@@ -6,6 +6,8 @@
     machine =
       { pkgs, ... }:
       {
+        systemd.services.technitium-dns-server.serviceConfig.Restart = lib.mkForce "no";
+
         services.technitium-dns-server = {
           enable = true;
           openFirewall = true;
