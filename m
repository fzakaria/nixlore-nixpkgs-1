From: "Gabe Dunn" <gabe@sent.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextjs-ollama-llm-ui: fix for respecting ollamaUrl config option
Date: Thu, 13 Jun 2024 03:01:52 +0000
Message-ID: <319456.patch.8b182a177f64@nixpkgs.nixlore.dev>
In-Reply-To: <319456@nixpkgs.nixlore.dev>
References: <319456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319456/commits/8b182a177f64f5465c71b5a11664c43ff53b7e71
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextjs-ollama-llm-ui.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextjs-ollama-llm-ui.nix b/nixos/modules/services/web-apps/nextjs-ollama-llm-ui.nix
index d58210c8d961..9bd2cf310c0a 100644
--- a/nixos/modules/services/web-apps/nextjs-ollama-llm-ui.nix
+++ b/nixos/modules/services/web-apps/nextjs-ollama-llm-ui.nix
@@ -7,7 +7,7 @@
 let
   cfg = config.services.nextjs-ollama-llm-ui;
   # we have to override the URL to a Ollama service here, because it gets baked into the web app.
-  nextjs-ollama-llm-ui = cfg.package.override { ollamaUrl = "https://ollama.lambdablob.com"; };
+  nextjs-ollama-llm-ui = cfg.package.override { inherit (cfg) ollamaUrl; };
 in
 {
   options = {
