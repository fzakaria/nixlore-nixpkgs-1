From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] anubis: add updateScript
Date: Wed, 11 Jun 2025 19:45:32 +0000
Message-ID: <415932.patch.252c081da08a@nixpkgs.nixlore.dev>
In-Reply-To: <415932@nixpkgs.nixlore.dev>
References: <415932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415932/commits/252c081da08a66104913d3262bd922b3074fd05a
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anubis/package.nix | 1 +
 pkgs/by-name/an/anubis/update.sh   | 8 ++++++++
 2 files changed, 9 insertions(+)
 create mode 100755 pkgs/by-name/an/anubis/update.sh

diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
index c91b81bd394c..c5976c41a4ab 100644
--- a/pkgs/by-name/an/anubis/package.nix
+++ b/pkgs/by-name/an/anubis/package.nix
@@ -70,6 +70,7 @@ buildGoModule (finalAttrs: {
   '';
 
   passthru.tests = { inherit (nixosTests) anubis; };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     description = "Weighs the soul of incoming HTTP requests using proof-of-work to stop AI crawlers";
diff --git a/pkgs/by-name/an/anubis/update.sh b/pkgs/by-name/an/anubis/update.sh
new file mode 100755
index 000000000000..62f67a857d0c
--- /dev/null
+++ b/pkgs/by-name/an/anubis/update.sh
@@ -0,0 +1,8 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update
+
+set -euo pipefail
+
+nix-update anubis --src-only
+nix-update anubis.xess --version=skip
+nix-update anubis --version=skip
