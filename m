From: "Kamillaova" <me@kamillaova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/postfixadmin: add `set -o pipefail` for `postfixadmin-postgres` script
Date: Sat, 01 Mar 2025 12:20:40 +0000
Message-ID: <386072.patch.432a5d05a150@nixpkgs.nixlore.dev>
In-Reply-To: <386072@nixpkgs.nixlore.dev>
References: <386072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386072/commits/432a5d05a1502d153de72449143d7d093d57d4b8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bab7f1e99e98a993cbaacf4b3fd65dd7ff41bc13)
---
 nixos/modules/services/mail/postfixadmin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/postfixadmin.nix b/nixos/modules/services/mail/postfixadmin.nix
index ba7c279d5386..739141f614ce 100644
--- a/nixos/modules/services/mail/postfixadmin.nix
+++ b/nixos/modules/services/mail/postfixadmin.nix
@@ -156,7 +156,7 @@ in
         pkgs.util-linux
       ];
       script = ''
-        set -eu
+        set -euo pipefail
 
         PSQL() {
             psql --port=${toString pgsql.port} "$@"
