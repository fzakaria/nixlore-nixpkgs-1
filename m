From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libchewing: mark cross as broken
Date: Thu, 16 Jan 2025 08:39:42 +0000
Message-ID: <374250.patch.cc4da995d97f@nixpkgs.nixlore.dev>
In-Reply-To: <374250@nixpkgs.nixlore.dev>
References: <374250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374250/commits/cc4da995d97fb3e660df9dc8d701a47991841ff7
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libchewing/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libchewing/package.nix b/pkgs/by-name/li/libchewing/package.nix
index 5fe2d1090e8a..edc6b40d7f04 100644
--- a/pkgs/by-name/li/libchewing/package.nix
+++ b/pkgs/by-name/li/libchewing/package.nix
@@ -30,5 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
       ShamrockLee
     ];
     platforms = platforms.all;
+    # compile time tools init_database, dump_database are built for host
+    broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   };
 })
