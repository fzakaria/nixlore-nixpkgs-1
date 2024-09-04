From: "Korny666" <phtde@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm.fetchDeps: add proxy support
Date: Wed, 04 Sep 2024 12:26:59 +0000
Message-ID: <339523.patch.33b1b01e0128@nixpkgs.nixlore.dev>
In-Reply-To: <339523@nixpkgs.nixlore.dev>
References: <339523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339523/commits/33b1b01e0128cee76dc3b1855af45421a180ccd2
X-GitHub-Login: Korny666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When proxys are set in the enviroment respect them.
Such as https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/build-support/fetchurl/default.nix#L26
---
 pkgs/development/tools/pnpm/fetch-deps/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
index e5032da10590..4ef68fdd50c8 100644
--- a/pkgs/development/tools/pnpm/fetch-deps/default.nix
+++ b/pkgs/development/tools/pnpm/fetch-deps/default.nix
@@ -46,6 +46,8 @@
           yq
         ];
 
+        impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+
         installPhase = ''
           runHook preInstall
 
