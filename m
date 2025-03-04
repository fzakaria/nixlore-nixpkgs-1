From: "Willi Carlsen" <carlsenwilli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] granted: remove 'withFish' flag
Date: Tue, 04 Mar 2025 13:43:40 +0000
Message-ID: <387013.patch.bf5a2b16aefc@nixpkgs.nixlore.dev>
In-Reply-To: <387013@nixpkgs.nixlore.dev>
References: <387013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387013/commits/bf5a2b16aefcc0a550f4db0808fcf49a2e7a5830
X-GitHub-Login: wcarlsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Willi Carlsen <carlsenwilli@gmail.com>
---
 pkgs/by-name/gr/granted/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/granted/package.nix b/pkgs/by-name/gr/granted/package.nix
index db1a5258ea65..1339b6dfdcf6 100644
--- a/pkgs/by-name/gr/granted/package.nix
+++ b/pkgs/by-name/gr/granted/package.nix
@@ -4,8 +4,6 @@
   nix-update-script,
   versionCheckHook,
 
-  fish,
-
   lib,
   makeWrapper,
   xdg-utils,
@@ -78,7 +76,7 @@ buildGoModule rec {
       # Install fish script
       install -Dm755 $src/scripts/assume.fish $out/share/assume.fish
       substituteInPlace $out/share/assume.fish \
-        --replace /bin/fish ${fish}/bin/fish
+        --replace-fail "#!/bin/fish" "#!/usr/bin/env fish"
     '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
