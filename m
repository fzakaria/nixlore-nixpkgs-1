From: "Arne Keller" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .devcontainer: tweaks
Date: Mon, 13 Jan 2025 12:24:31 +0000
Message-ID: <373427.patch.e9c59776b3d4@nixpkgs.nixlore.dev>
In-Reply-To: <373427@nixpkgs.nixlore.dev>
References: <373427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373427/commits/e9c59776b3d4824e13e9e0b9a96497bf18d0252a
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .devcontainer/devcontainer.json | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/.devcontainer/devcontainer.json b/.devcontainer/devcontainer.json
index 18afce75372b..02b2f9f0273d 100644
--- a/.devcontainer/devcontainer.json
+++ b/.devcontainer/devcontainer.json
@@ -3,7 +3,22 @@
   "image": "mcr.microsoft.com/devcontainers/universal:2-linux",
   "features": {
     "ghcr.io/devcontainers/features/nix:1": {
-      "multiUser": false
+      // fails in the devcontainer sandbox, enable sandbox via config instead
+      "multiUser": false,
+      "packages": "nixd,nixfmt-unstable",
+      "extraNixConfig": "experimental-features = nix-command flakes,sandbox = true"
+    }
+  },
+  "customizations": {
+    "vscode": {
+      "extensions": [
+        "jnoortheen.nix-ide"
+      ],
+      "settings": {
+        "nix.formatterPath": "nixfmt-rfc-style",
+        "nix.enableLanguageServer": true,
+        "nix.serverPath": "nixd"
+      }
     }
   },
   "remoteEnv": {
