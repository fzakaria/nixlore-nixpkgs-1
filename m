From: "Akshay Mankar" <itsakshaymankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matrix-appservice-irc: Allow syscalls in the @chown set
Date: Sun, 03 Dec 2023 13:53:20 +0000
Message-ID: <271870.patch.296e03f3e4d3@nixpkgs.nixlore.dev>
In-Reply-To: <271870@nixpkgs.nixlore.dev>
References: <271870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271870/commits/296e03f3e4d381f4b946f5177a42f789977c32c0
X-GitHub-Login: akshaymankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The preStart script uses sed, which calls fchown.
---
 nixos/modules/services/matrix/appservice-irc.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/matrix/appservice-irc.nix b/nixos/modules/services/matrix/appservice-irc.nix
index d153ffc2ace8..ed15641e3710 100644
--- a/nixos/modules/services/matrix/appservice-irc.nix
+++ b/nixos/modules/services/matrix/appservice-irc.nix
@@ -216,6 +216,7 @@ in {
         SystemCallFilter = [
           "@system-service @pkey"
           "~@privileged @resources"
+          "@chown"
         ];
         SystemCallArchitectures = "native";
         # AF_UNIX is required to connect to a postgres socket.
