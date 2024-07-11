From: "euxane" <euxane.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fcgiwrap: fix doc for socket owner defaults
Date: Thu, 11 Jul 2024 12:12:07 +0000
Message-ID: <326298.patch.c1d5d495e5be@nixpkgs.nixlore.dev>
In-Reply-To: <326298@nixpkgs.nixlore.dev>
References: <326298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326298/commits/c1d5d495e5be763a37516da660b17d65b2259398
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When left to `null`, the UNIX socket owner and groups are set to root
by systemd. The options' documentation was incorrect here. The default
effect remains that the socket is private by default.
---
 nixos/modules/services/web-servers/fcgiwrap.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/fcgiwrap.nix b/nixos/modules/services/web-servers/fcgiwrap.nix
index 29ddd39942c6..7da0a7c7fbea 100644
--- a/nixos/modules/services/web-servers/fcgiwrap.nix
+++ b/nixos/modules/services/web-servers/fcgiwrap.nix
@@ -54,7 +54,7 @@ in {
         default = null;
         description = ''
           User to be set as owner of the UNIX socket.
-          Defaults to the process running user.
+          Defaults to root.
         '';
       };
 
@@ -63,7 +63,7 @@ in {
         default = null;
         description = ''
           Group to be set as owner of the UNIX socket.
-          Defaults to the process running group.
+          Defaults to root.
         '';
       };
 
