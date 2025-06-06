From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/mastodon: remove services.mastodon.otpSecretFile option
Date: Fri, 06 Jun 2025 12:15:59 +0000
Message-ID: <414502.patch.704a7b9372e8@nixpkgs.nixlore.dev>
In-Reply-To: <414502@nixpkgs.nixlore.dev>
References: <414502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414502/commits/704a7b9372e838825b0145fcc124cca434d0c6ae
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 7ab912f2e00d..97831f494d13 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -254,6 +254,11 @@ in
       "mastodon"
       "streamingPort"
     ] "Mastodon currently doesn't support streaming via TCP ports. Please open a PR if you need this.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "mastodon"
+      "otpSecretFile"
+    ] "The OTP_SECRET option was removed from Mastodon in version 4.4.0")
   ];
 
   options = {
