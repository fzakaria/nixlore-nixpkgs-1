From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] screen: mark as broken on darwin
Date: Wed, 22 Jan 2025 23:23:54 +0000
Message-ID: <375953.patch.d5ea40e12558@nixpkgs.nixlore.dev>
In-Reply-To: <375953@nixpkgs.nixlore.dev>
References: <375953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375953/commits/d5ea40e125589d37677f0d90b205152aade6ad79
X-GitHub-Login: TanelDettenborn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling PAM doesn't help much.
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
