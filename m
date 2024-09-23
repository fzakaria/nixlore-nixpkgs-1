From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] libremidi: explicitly set strictDeps as false
Date: Mon, 23 Sep 2024 13:43:01 +0000
Message-ID: <343963.patch.fe550aec2b23@nixpkgs.nixlore.dev>
In-Reply-To: <343963@nixpkgs.nixlore.dev>
References: <343963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343963/commits/fe550aec2b235e7524f7980781ffc6d9fa29ab8e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because setting it as true breaks obs-studio-plugins.advanced-scene-switcher
---
 pkgs/by-name/li/libremidi/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libremidi/package.nix b/pkgs/by-name/li/libremidi/package.nix
index 560ebc00b029..0395afa80c0e 100644
--- a/pkgs/by-name/li/libremidi/package.nix
+++ b/pkgs/by-name/li/libremidi/package.nix
@@ -41,6 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
       CoreServices
     ];
 
+  # Bug: set this as true breaks obs-studio-plugins.advanced-scene-switcher
+  strictDeps = false;
+
   postInstall = ''
     cp -r $src/include $out
   '';
