From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/homebox: allow using UNIX sockets
Date: Mon, 07 Apr 2025 20:49:47 +0000
Message-ID: <396915.patch.4ae49051cb02@nixpkgs.nixlore.dev>
In-Reply-To: <396915@nixpkgs.nixlore.dev>
References: <396915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396915/commits/4ae49051cb02ab0348ce28c9e51895926034ad8f
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary to use PostgreSQL with a local socket.
---
 nixos/modules/services/web-apps/homebox.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
index 06c9e05a1e90..69faba644fea 100644
--- a/nixos/modules/services/web-apps/homebox.nix
+++ b/nixos/modules/services/web-apps/homebox.nix
@@ -82,6 +82,7 @@ in
         ProcSubset = "pid";
         ProtectSystem = "strict";
         RestrictAddressFamilies = [
+          "AF_UNIX"
           "AF_INET"
           "AF_INET6"
           "AF_NETLINK"
