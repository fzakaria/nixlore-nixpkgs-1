From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] htop: finalAttrs design pattern
Date: Sun, 18 Aug 2024 03:13:59 +0000
Message-ID: <335500.patch.4aa0440f8c56@nixpkgs.nixlore.dev>
In-Reply-To: <335500@nixpkgs.nixlore.dev>
References: <335500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335500/commits/4aa0440f8c56bc73504e82e5a0e8eac774c9ae08
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ht/htop/package.nix b/pkgs/by-name/ht/htop/package.nix
index 1dc8d212db71..30609007b225 100644
--- a/pkgs/by-name/ht/htop/package.nix
+++ b/pkgs/by-name/ht/htop/package.nix
@@ -18,14 +18,14 @@ let
   inherit (darwin) IOKit;
 in
 assert systemdSupport -> stdenv.isLinux;
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "htop";
   version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "htop-dev";
     repo = "htop";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-qDhQkzY2zj2yxbgFUXwE0MGEgAFOsAhnapUuetO9WTw=";
   };
 
@@ -74,4 +74,4 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/htop-dev/htop/blob/main/ChangeLog";
     mainProgram = "htop";
   };
-}
+})
