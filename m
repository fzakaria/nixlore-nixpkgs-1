From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhugetlbfs: make meta.badPlatforms flat
Date: Mon, 30 Oct 2023 02:51:08 +0000
Message-ID: <264290.patch.b45ec9b195c0@nixpkgs.nixlore.dev>
In-Reply-To: <264290@nixpkgs.nixlore.dev>
References: <264290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264290/commits/b45ec9b195c0abebfad558b56e9a08ccbd70a965
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change fixes ofborg eval error
---
 pkgs/development/libraries/libhugetlbfs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libhugetlbfs/default.nix b/pkgs/development/libraries/libhugetlbfs/default.nix
index f6662f7ffcfb..8e036cc663cd 100644
--- a/pkgs/development/libraries/libhugetlbfs/default.nix
+++ b/pkgs/development/libraries/libhugetlbfs/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ qyliss ];
     license = licenses.lgpl21Plus;
     platforms = platforms.linux;
-    badPlatforms = [
+    badPlatforms = flatten [
       systems.inspect.platformPatterns.isStatic
       systems.inspect.patterns.isMusl
       systems.inspect.patterns.isAarch64
