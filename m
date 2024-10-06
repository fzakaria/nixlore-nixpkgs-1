From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] nixos/searx: drop searx compatibility
Date: Sun, 06 Oct 2024 02:01:15 +0000
Message-ID: <346777.patch.3497e6a8afc4@nixpkgs.nixlore.dev>
In-Reply-To: <346777@nixpkgs.nixlore.dev>
References: <346777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346777/commits/3497e6a8afc4a433ce2aec9eb0977dbc90f1a323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/searx.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index c2ca1d28cd54..0253375fbb86 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -109,7 +109,7 @@ in
 
           ::: {.note}
           For available settings, see the Searx
-          [docs](https://searx.github.io/searx/admin/settings.html).
+          [docs](https://docs.searxng.org/admin/settings/index.html).
           :::
         '';
       };
@@ -298,9 +298,6 @@ in
         enable-threads = true;
         module = "searx.webapp";
         env = [
-          # TODO: drop this as it is only required for searx
-          "SEARX_SETTINGS_PATH=${cfg.settingsFile}"
-          # searxng compatibility https://github.com/searxng/searxng/issues/1519
           "SEARXNG_SETTINGS_PATH=${cfg.settingsFile}"
         ];
         buffer-size = 32768;
