From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] seabios: mark Darwin as a bad platform
Date: Wed, 29 Nov 2023 19:19:12 +0000
Message-ID: <271008.patch.87a5d76ddd6e@nixpkgs.nixlore.dev>
In-Reply-To: <271008@nixpkgs.nixlore.dev>
References: <271008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271008/commits/87a5d76ddd6e4ddb1ca084aa6d3a0b3163f6156e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it is broken on Clang...
---
 pkgs/applications/virtualization/seabios/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/virtualization/seabios/default.nix b/pkgs/applications/virtualization/seabios/default.nix
index cfe4b0eb974c..713f58702113 100644
--- a/pkgs/applications/virtualization/seabios/default.nix
+++ b/pkgs/applications/virtualization/seabios/default.nix
@@ -67,5 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.systems.inspect.patternLogicalAnd
       lib.systems.inspect.patterns.isUnix
       lib.systems.inspect.patterns.isx86;
+    badPlatforms = [ lib.systems.inspect.patterns.isDarwin ];
   };
 })
