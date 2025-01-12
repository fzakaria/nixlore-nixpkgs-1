From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mudlet: fix strictDeps build
Date: Sun, 12 Jan 2025 14:44:48 +0000
Message-ID: <373208.patch.f0f9237a399c@nixpkgs.nixlore.dev>
In-Reply-To: <373208@nixpkgs.nixlore.dev>
References: <373208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373208/commits/f0f9237a399cb7ac4aca54a0ea3a4a2dc0a72837
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lua is required to generate some JSON files.
---
 pkgs/games/mudlet/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
index eef4560e386a..e2e02c45da65 100644
--- a/pkgs/games/mudlet/default.nix
+++ b/pkgs/games/mudlet/default.nix
@@ -77,6 +77,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     git
+    luaEnv
     pkg-config
     qttools
     which
