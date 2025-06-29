From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gotify-server: remove Go reference
Date: Sun, 29 Jun 2025 17:39:38 +0000
Message-ID: <421071.patch.5c6d52cb60dd@nixpkgs.nixlore.dev>
In-Reply-To: <421071@nixpkgs.nixlore.dev>
References: <421071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421071/commits/5c6d52cb60dd873621b07f6cb126e79d85f5df18
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gotify/server/pull/581
---
 pkgs/by-name/go/gotify-server/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/go/gotify-server/package.nix b/pkgs/by-name/go/gotify-server/package.nix
index 1ddcc27bd420..9ffe22d027f6 100644
--- a/pkgs/by-name/go/gotify-server/package.nix
+++ b/pkgs/by-name/go/gotify-server/package.nix
@@ -19,12 +19,6 @@ buildGoModule rec {
     hash = "sha256-9vIReA29dWf3QwUYEW8JhzF9o74JZqG4zGobgI+gIWE=";
   };
 
-  # With `allowGoReference = true;`, `buildGoModule` adds the `-trimpath`
-  # argument for Go builds which apparently breaks the UI like this:
-  #
-  #   server[780]: stat /var/lib/private/ui/build/index.html: no such file or directory
-  allowGoReference = true;
-
   vendorHash = "sha256-rs6EfnJT6Jgif2TR5u5Tp5/Ozn+4uhSapksyKFnQiCo=";
 
   doCheck = false;
