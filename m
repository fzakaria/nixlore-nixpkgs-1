From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] eternal-terminal: drop `darwin.libutil` dependency
Date: Tue, 05 Nov 2024 17:16:43 +0000
Message-ID: <353873.patch.6c32a119a5f7@nixpkgs.nixlore.dev>
In-Reply-To: <353873@nixpkgs.nixlore.dev>
References: <353873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353873/commits/6c32a119a5f768a8678c0b9a2ff6433f8b879e0c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/eternal-terminal/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/networking/eternal-terminal/default.nix b/pkgs/tools/networking/eternal-terminal/default.nix
index c580d02a794f..3096ea67840f 100644
--- a/pkgs/tools/networking/eternal-terminal/default.nix
+++ b/pkgs/tools/networking/eternal-terminal/default.nix
@@ -32,8 +32,6 @@ stdenv.mkDerivation rec {
     openssl
     protobuf
     zlib
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.libutil
   ];
 
   preBuild = ''
