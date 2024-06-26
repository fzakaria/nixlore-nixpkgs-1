From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] jekyll: Use an idiomatic way to get script directory
Date: Wed, 26 Jun 2024 17:08:43 +0000
Message-ID: <322690.patch.27312ae23011@nixpkgs.nixlore.dev>
In-Reply-To: <322690@nixpkgs.nixlore.dev>
References: <322690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322690/commits/27312ae230117c8525fc602d2f854d352664a46f
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See elsewhere in the repo and <https://stackoverflow.com/a/246128/96588>.
---
 pkgs/applications/misc/jekyll/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/jekyll/update.sh b/pkgs/applications/misc/jekyll/update.sh
index 798c7c9c37c4..d4fc200e1789 100755
--- a/pkgs/applications/misc/jekyll/update.sh
+++ b/pkgs/applications/misc/jekyll/update.sh
@@ -3,7 +3,7 @@
 
 set -o errexit -o nounset
 
-BASEDIR="$(dirname "$(readlink -f $0)")"
+BASEDIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
 
 for directory in "basic" "full"; do
   pushd "$BASEDIR/$directory"
