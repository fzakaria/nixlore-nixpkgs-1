From: "Diego B. Fernandez" <2291571+diegobfernandez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babashka: Add -H:PageSize=64K build option on aarch64
Date: Mon, 20 Nov 2023 17:25:21 +0000
Message-ID: <268774.patch.3dae4cba4930@nixpkgs.nixlore.dev>
In-Reply-To: <268774@nixpkgs.nixlore.dev>
References: <268774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268774/commits/3dae4cba49308bc1358d05217cd6554b41dedbd5
X-GitHub-Login: diegobfernandez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes babashka compatible with all aarch64 page sizes, 4K, 16K and 64K.
Upstream changes: https://github.com/babashka/babashka/pull/1606
---
 pkgs/development/interpreters/babashka/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/interpreters/babashka/default.nix b/pkgs/development/interpreters/babashka/default.nix
index 7f8281dd1de2..bd580743fb5a 100644
--- a/pkgs/development/interpreters/babashka/default.nix
+++ b/pkgs/development/interpreters/babashka/default.nix
@@ -5,6 +5,7 @@
 , fetchurl
 , writeScript
 , installShellFiles
+, stdenv
 }:
 
 let
@@ -28,6 +29,8 @@ let
       "--no-fallback"
       "--native-image-info"
       "--enable-preview"
+    ] ++ lib.optionals stdenv.isAarch64 [
+      "-H:PageSize=64K"
     ];
 
     doInstallCheck = true;
