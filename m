From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] etebase-server: default to withLdap = false
Date: Thu, 11 Jul 2024 22:55:59 +0000
Message-ID: <326398.patch.48c3bb5824b0@nixpkgs.nixlore.dev>
In-Reply-To: <326398@nixpkgs.nixlore.dev>
References: <326398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326398/commits/48c3bb5824b03c223b3eceb4d4e2cad56c221e2e
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as it's not unsual to run it without ldap and python-ldap is currently broken on master for python 3.12.
---
 pkgs/servers/etebase/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
index f3ee68352ee0..07a084f91e36 100644
--- a/pkgs/servers/etebase/default.nix
+++ b/pkgs/servers/etebase/default.nix
@@ -1,7 +1,7 @@
 { lib
 , fetchFromGitHub
-, withLdap ? true
 , python3
+, withLdap ? false
 , withPostgres ? true
 , nix-update-script
 , nixosTests
