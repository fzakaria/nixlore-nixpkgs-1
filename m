From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firefox: disable updates when policies when programs.firefox.policies is defined
Date: Wed, 20 Dec 2023 12:57:06 +0000
Message-ID: <275637.patch.a3c199721561@nixpkgs.nixlore.dev>
In-Reply-To: <275637@nixpkgs.nixlore.dev>
References: <275637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275637/commits/a3c199721561d0bfb03c72ee9b5d2120bd46ea1e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the default value in the wrapper was just silently overwritten
and firefox prompted you for updates.
---
 nixos/modules/programs/firefox.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
index 1edf935d1649..29c567783e27 100644
--- a/nixos/modules/programs/firefox.nix
+++ b/nixos/modules/programs/firefox.nix
@@ -284,6 +284,7 @@ in
 
     # Preferences are converted into a policy
     programs.firefox.policies = {
+      DisableAppUpdate = true;
       Preferences = (mapAttrs
         (_: value: { Value = value; Status = cfg.preferencesStatus; })
         cfg.preferences);
