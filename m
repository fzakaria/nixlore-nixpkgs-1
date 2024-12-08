From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plex: fix fhsenv version
Date: Sun, 08 Dec 2024 11:04:20 +0000
Message-ID: <363160.patch.5f1feb132a08@nixpkgs.nixlore.dev>
In-Reply-To: <363160@nixpkgs.nixlore.dev>
References: <363160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363160/commits/5f1feb132a080337182c21d7decdc254f2784089
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/plex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
index fb05188c8d49..ab56662fa402 100644
--- a/pkgs/servers/plex/default.nix
+++ b/pkgs/servers/plex/default.nix
@@ -10,9 +10,9 @@
 }:
 
 buildFHSEnv {
-  name = "plexmediaserver";
+  pname = "plexmediaserver";
 
-  inherit (plexRaw) meta;
+  inherit (plexRaw) version meta;
 
   # Plex does some magic to detect if it is already running.
   # The separate PID namespace somehow breaks this and Plex is thinking it's already
