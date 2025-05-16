From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkspiffs: remove redundant doCheck attribute
Date: Fri, 16 May 2025 13:15:35 +0000
Message-ID: <407624.patch.8e9d24863d3c@nixpkgs.nixlore.dev>
In-Reply-To: <407624@nixpkgs.nixlore.dev>
References: <407624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407624/commits/8e9d24863d3c3957c0642180b011733f63480733
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/mkspiffs/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/filesystems/mkspiffs/default.nix b/pkgs/tools/filesystems/mkspiffs/default.nix
index 00b0da851e0c..225385887076 100644
--- a/pkgs/tools/filesystems/mkspiffs/default.nix
+++ b/pkgs/tools/filesystems/mkspiffs/default.nix
@@ -40,8 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     "SPIFFS_VERSION=unknown"
   ];
 
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-
   installPhase = ''
     install -Dm755 -t $out/bin mkspiffs
   '';
