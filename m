From: "Florian Sesser" <florian@leastauthority.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] tahoe: Listen on IPv6 in addition to IPv4
Date: Wed, 14 May 2025 21:33:44 +0000
Message-ID: <407172.patch.27dcb19e2423@nixpkgs.nixlore.dev>
In-Reply-To: <407172@nixpkgs.nixlore.dev>
References: <407172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407172/commits/27dcb19e2423d00fde1eda352776a4ce93da8945
X-GitHub-Login: hacklschorsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By using a tcp6 socket instead of a tcp4 socket, we
can have a "dual stack" configuration without having
to create two server endpoints in Twisted python.

Ref https://en.wikipedia.org/wiki/IPv6#IPv4-mapped_IPv6_addresses
---
 nixos/modules/services/network-filesystems/tahoe.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/tahoe.nix b/nixos/modules/services/network-filesystems/tahoe.nix
index 1176fb3131fc..1da9d64f0f59 100644
--- a/nixos/modules/services/network-filesystems/tahoe.nix
+++ b/nixos/modules/services/network-filesystems/tahoe.nix
@@ -197,7 +197,7 @@ in
 
               [node]
               nickname = ${settings.nickname}
-              tub.port = ${toString settings.tub.port}
+              tub.port = tcp6:${toString settings.tub.port}
               ${lib.optionalString (settings.tub.location != null) "tub.location = ${settings.tub.location}"}
             '';
           }
@@ -273,11 +273,11 @@ in
 
               [node]
               nickname = ${settings.nickname}
-              tub.port = ${toString settings.tub.port}
+              tub.port = tcp6:${toString settings.tub.port}
               ${lib.optionalString (settings.tub.location != null) "tub.location = ${settings.tub.location}"}
               # This is a Twisted endpoint. Twisted Web doesn't work on
               # non-TCP. ~ C.
-              web.port = tcp:${toString settings.web.port}
+              web.port = tcp6:${toString settings.web.port}
 
               [client]
               ${lib.optionalString (
