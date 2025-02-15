From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/weblate: run the integration test without --deploy for now
Date: Sat, 15 Feb 2025 15:27:48 +0000
Message-ID: <382341.patch.23157759ebff@nixpkgs.nixlore.dev>
In-Reply-To: <382341@nixpkgs.nixlore.dev>
References: <382341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382341/commits/23157759ebffc7d56de7d205542d848e560bd415
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/weblate.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/web-apps/weblate.nix b/nixos/tests/web-apps/weblate.nix
index 40d60f7e5f99..b294dd01cfe5 100644
--- a/nixos/tests/web-apps/weblate.nix
+++ b/nixos/tests/web-apps/weblate.nix
@@ -97,6 +97,7 @@ import ../make-test-python.nix (
       # TODO: Check sending and receiving email.
       # server.wait_for_unit("postfix.service")
 
+      server.succeed("sudo -iu weblate -- weblate check")
       # TODO: The goal is for this to succeed, but there are still some checks failing.
       # server.succeed("sudo -iu weblate -- weblate check --deploy")
     '';
