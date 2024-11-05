From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libamplsolver: mark cross-compile as broken
Date: Tue, 05 Nov 2024 15:55:05 +0000
Message-ID: <353865.patch.fd45458624e1@nixpkgs.nixlore.dev>
In-Reply-To: <353865@nixpkgs.nixlore.dev>
References: <353865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353865/commits/fd45458624e1c4268142d715726218556859ca8c
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/libamplsolver/default.nix            | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/science/math/libamplsolver/default.nix b/pkgs/development/libraries/science/math/libamplsolver/default.nix
index 5eaa3cf54915..bfaad6cbc767 100644
--- a/pkgs/development/libraries/science/math/libamplsolver/default.nix
+++ b/pkgs/development/libraries/science/math/libamplsolver/default.nix
@@ -35,5 +35,7 @@ stdenv.mkDerivation rec {
     license = [ licenses.mit ];
     platforms = platforms.unix;
     maintainers = with maintainers; [ aanderse ];
+    # generates header at compile time
+    broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   };
 }
