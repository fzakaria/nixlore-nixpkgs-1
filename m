From: "fredrikr79" <fredrikrobertsen7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/coturn: allow unix socket
Date: Sun, 30 Mar 2025 16:54:58 +0000
Message-ID: <394670.patch.0e68b25955b7@nixpkgs.nixlore.dev>
In-Reply-To: <394670@nixpkgs.nixlore.dev>
References: <394670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394670/commits/0e68b25955b7a844b80b603f162af2183e30756f
X-GitHub-Login: fredrikr79
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hardening previously disallowed unix socket, which is used for the
systemd notify communication.
---
 nixos/modules/services/networking/coturn.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/coturn.nix b/nixos/modules/services/networking/coturn.nix
index 95372945d91f..044d3ba0b791 100644
--- a/nixos/modules/services/networking/coturn.nix
+++ b/nixos/modules/services/networking/coturn.nix
@@ -413,6 +413,7 @@ in
                 [
                   "AF_INET"
                   "AF_INET6"
+                  "AF_UNIX"
                 ]
                 ++ lib.optionals (cfg.listening-ips == [ ]) [
                   # only used for interface discovery when no listening ips are configured
