From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] screen: mark as broken on darwin
Date: Fri, 16 May 2025 13:46:49 +0000
Message-ID: <407632.patch.59f85b8457b9@nixpkgs.nixlore.dev>
In-Reply-To: <407632@nixpkgs.nixlore.dev>
References: <407632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407632/commits/59f85b8457b95beb7d0f84aecc8a22f6e0bc1e8f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling PAM doesn't help much.

(cherry picked from commit d5ea40e125589d37677f0d90b205152aade6ad79)
---
 pkgs/tools/misc/screen/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/screen/default.nix b/pkgs/tools/misc/screen/default.nix
index 0ea61f0650fa..f19716bbc960 100644
--- a/pkgs/tools/misc/screen/default.nix
+++ b/pkgs/tools/misc/screen/default.nix
@@ -71,5 +71,7 @@ stdenv.mkDerivation rec {
 
     platforms = platforms.unix;
     maintainers = [ ];
+    # checking for PAM support... configure: error: no
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
