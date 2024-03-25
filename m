From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] adom: run unpackPhase properly
Date: Mon, 25 Mar 2024 23:26:39 +0000
Message-ID: <299045.patch.360f3cceddae@nixpkgs.nixlore.dev>
In-Reply-To: <299045@nixpkgs.nixlore.dev>
References: <299045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045/commits/360f3cceddae8f0ab348022d5e74772d165138e3
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't assume if it is a Bash function or a Bash variable.
---
 pkgs/games/adom/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/adom/default.nix b/pkgs/games/adom/default.nix
index bef9d1b42d32..554e3bd3e23a 100644
--- a/pkgs/games/adom/default.nix
+++ b/pkgs/games/adom/default.nix
@@ -21,7 +21,8 @@ stdenv.mkDerivation rec {
   buildCommand = ''
     . $stdenv/setup
 
-    unpackPhase
+    # Run unpackPhase without cd to sourceRoot
+    eval "''${unpackPhase:-unpackPhase}"
 
     mkdir -pv $out
     cp -r -t $out adom/*
