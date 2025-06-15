From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] postfix: switch mirror in postfix update script
Date: Sun, 15 Jun 2025 01:08:27 +0000
Message-ID: <416840.patch.c87ebafd970a@nixpkgs.nixlore.dev>
In-Reply-To: <416840@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840/commits/c87ebafd970a5e1ea08d51a65c7267f8686e9f95
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the official mirror list the johnriley cdn went offline around
2025-03-03.
---
 pkgs/by-name/po/postfix/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/postfix/update.sh b/pkgs/by-name/po/postfix/update.sh
index eacb548bc002..edd52c5c5c54 100755
--- a/pkgs/by-name/po/postfix/update.sh
+++ b/pkgs/by-name/po/postfix/update.sh
@@ -5,6 +5,6 @@ set -eu -o pipefail
 
 # Expect the text in format of '<a href="official/postfix-3.7.4.tar.gz">Source code</a> |'
 # Stable release goes first.
-new_version="$(curl -s http://cdn.postfix.johnriley.me/mirrors/postfix-release/index.html |
+new_version="$(curl -s https://postfix-mirror.horus-it.com/postfix-release/index.html |
     pcregrep -o1 '"official/postfix-([0-9.]+)[.]tar[.]gz">' | head -n1)"
 update-source-version postfix "$new_version"
