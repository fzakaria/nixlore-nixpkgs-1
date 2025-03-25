From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/nextcloud: clarify support status of apps in the manual
Date: Tue, 25 Mar 2025 12:45:33 +0000
Message-ID: <393069.patch.773094b49c1a@nixpkgs.nixlore.dev>
In-Reply-To: <393069@nixpkgs.nixlore.dev>
References: <393069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393069/commits/773094b49c1abd8a6927e6c6a7b5167ec1cc3cd6
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Realized that this is something, I discussed with Benedikt, but wasn't
written down somewhere.
---
 nixos/modules/services/web-apps/nextcloud.md | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.md b/nixos/modules/services/web-apps/nextcloud.md
index 316659141e47..700cee34f4f8 100644
--- a/nixos/modules/services/web-apps/nextcloud.md
+++ b/nixos/modules/services/web-apps/nextcloud.md
@@ -241,7 +241,20 @@ This can be configured with the [](#opt-services.nextcloud.phpExtraExtensions) s
 
 Alternatively, extra apps can also be declared with the [](#opt-services.nextcloud.extraApps) setting.
 When using this setting, apps can no longer be managed statefully because this can lead to Nextcloud updating apps
-that are managed by Nix. If you want automatic updates it is recommended that you use web interface to install apps.
+that are managed by Nix:
+
+```nix
+{ config, pkgs, ... }: {
+  services.nextcloud.extraApps = with config.services.nextcloud.package.packages.apps; [
+    inherit user_oidc calendar contacts;
+  ];
+}
+```
+
+Keep in mind that this is essentially a mirror of the apps from the appstore, but managed in
+nixpkgs. This is by no means a curated list of apps that receive special testing on each update.
+
+If you want automatic updates it is recommended that you use web interface to install apps.
 
 ## Known warnings {#module-services-nextcloud-known-warnings}
 
