From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: remove workspace package with broken symlinks
Date: Wed, 12 Feb 2025 10:57:57 +0000
Message-ID: <381428.patch.0892003d799c@nixpkgs.nixlore.dev>
In-Reply-To: <381428@nixpkgs.nixlore.dev>
References: <381428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381428/commits/0892003d799c8c2f6ff58aa395ba0c4cc75e2902
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mastodon/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
index 6c71ac6e7b4f..f1f96a2d0b4b 100644
--- a/pkgs/servers/mastodon/default.nix
+++ b/pkgs/servers/mastodon/default.nix
@@ -74,6 +74,10 @@ stdenv.mkDerivation rec {
       yarn cache clean --all
       rm -rf ~/node_modules/.cache
 
+      # Remove workspace "package" as it contains broken symlinks
+      # See https://github.com/NixOS/nixpkgs/issues/380366
+      rm -rf ~/node_modules/@mastodon
+
       # Remove execute permissions
       find ~/public/assets -type f ! -perm 0555 \
         -exec chmod 0444 {} ';'
