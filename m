From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] openssh: add numinit as maintainer
Date: Thu, 10 Apr 2025 09:14:00 +0000
Message-ID: <397626.patch.ef4ac4cc7bf8@nixpkgs.nixlore.dev>
In-Reply-To: <397626@nixpkgs.nixlore.dev>
References: <397626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397626/commits/ef4ac4cc7bf8abf586a6d80efad9a4229f6dd998
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found issues in other distros' deployments of SSH daemons before
(e.g. CVE-2025-30095) -- happy to help make sure NixOS' is properly
maintained. If there's something wrong with OpenSSH, I'd like to
help triage and support whatever remediations I need to.

Discussed with Philip already to confirm over Discourse, prior to making
this commit the first time. :-)
---
 pkgs/tools/networking/openssh/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index 4215d99601d0..80e7ccfb746b 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -33,7 +33,12 @@ in
     };
 
     extraPatches = [ ./ssh-keysign-8.5.patch ];
-    extraMeta.maintainers = lib.teams.helsinki-systems.members ++ [ lib.maintainers.philiptaron ];
+    extraMeta.maintainers =
+      lib.teams.helsinki-systems.members
+      ++ (with lib.maintainers; [
+        numinit
+        philiptaron
+      ]);
   };
 
   openssh_hpn = common rec {
