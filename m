From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] _389-ds-base: remove broken=true
Date: Sun, 23 Jun 2024 14:39:24 +0000
Message-ID: <321977.patch.6cd2e19a75a4@nixpkgs.nixlore.dev>
In-Reply-To: <321977@nixpkgs.nixlore.dev>
References: <321977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321977/commits/6cd2e19a75a4c199c7aeb92aed65455fcd66f3dd
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 17d94493a054faef15bc7f45a7dc42c917361d3d)
---
 pkgs/servers/ldap/389/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/servers/ldap/389/default.nix b/pkgs/servers/ldap/389/default.nix
index d3c1643ebb83..c49f606c8fd7 100644
--- a/pkgs/servers/ldap/389/default.nix
+++ b/pkgs/servers/ldap/389/default.nix
@@ -150,9 +150,5 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
     maintainers = [ maintainers.ners ];
-    # https://hydra.nixos.org/build/249763145, doesn't build since glibc 2.39.
-    # Potential fix is documented in https://github.com/389ds/389-ds-base/issues/5332,
-    # but it doesn't apply here.
-    broken = true;
   };
 }
