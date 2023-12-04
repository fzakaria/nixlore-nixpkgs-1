From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/roundcube: adjust maxAttachmentSize, clarify documentation
Date: Mon, 04 Dec 2023 03:16:30 +0000
Message-ID: <271968.patch.54a9a81e1b7a@nixpkgs.nixlore.dev>
In-Reply-To: <271968@nixpkgs.nixlore.dev>
References: <271968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271968/commits/54a9a81e1b7aad6ff7da5c6ce5e2a66a0d6de7bf
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 nixos/modules/services/mail/roundcube.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
index c35ece8362f6..7d6d360b3654 100644
--- a/nixos/modules/services/mail/roundcube.nix
+++ b/nixos/modules/services/mail/roundcube.nix
@@ -96,10 +96,9 @@ in
       description = lib.mdDoc ''
         The maximum attachment size in MB.
 
-        Note: Since roundcube only uses 70% of max upload values configured in php
-        30% is added automatically to [](#opt-services.roundcube.maxAttachmentSize).
+        Note: Since there is some overhead in encoding attachments 37% is added automatically to offset this
       '';
-      apply = configuredMaxAttachmentSize: "${toString (configuredMaxAttachmentSize * 1.3)}M";
+      apply = configuredMaxAttachmentSize: "${toString (configuredMaxAttachmentSize * 1.37)}M";
     };
 
     extraConfig = mkOption {
