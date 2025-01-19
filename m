From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/public-inbox: bind key and cert paths
Date: Sun, 19 Jan 2025 13:13:25 +0000
Message-ID: <375048.patch.b9a7d1ba4177@nixpkgs.nixlore.dev>
In-Reply-To: <375048@nixpkgs.nixlore.dev>
References: <375048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375048/commits/b9a7d1ba4177ade220e3c7eee8d4169203f464f6
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, these can't be accessed by the service.
---
 nixos/modules/services/mail/public-inbox.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
index b1e4daa9f0e4..d709b0aac9de 100644
--- a/nixos/modules/services/mail/public-inbox.nix
+++ b/nixos/modules/services/mail/public-inbox.nix
@@ -81,6 +81,10 @@ let
             "${config.i18n.glibcLocales}"
           ]
           ++ mapAttrsToList (name: inbox: inbox.description) cfg.inboxes
+          ++ filter (x: x != null) [
+            cfg.${proto}.cert or null
+            cfg.${proto}.key or null
+          ]
           ++
             # Without confinement the whole Nix store
             # is made available to the service
