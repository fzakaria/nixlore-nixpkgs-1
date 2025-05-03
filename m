From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spacecookie: enable networking on darwin
Date: Sat, 03 May 2025 17:24:58 +0000
Message-ID: <403968.patch.765823c663b4@nixpkgs.nixlore.dev>
In-Reply-To: <403968@nixpkgs.nixlore.dev>
References: <403968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403968/commits/765823c663b4e43ded81820314b9169322abe231
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 972da7836895be2218b8f5d235c22a7dfbacdbf4)
---
 pkgs/development/haskell-modules/configuration-darwin.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 7fd78e50656f..8ac294c87977 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -20,6 +20,10 @@ self: super:
       __darwinAllowLocalNetworking = true;
     });
 
+    spacecookie = super.spacecookie.overrideAttrs (_: {
+      __darwinAllowLocalNetworking = true;
+    });
+
     streaming-commons = super.streaming-commons.overrideAttrs (_: {
       __darwinAllowLocalNetworking = true;
     });
