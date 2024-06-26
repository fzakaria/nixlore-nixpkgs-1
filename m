From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] jekyll: Remove unnecessary `readonly`
Date: Wed, 26 Jun 2024 17:08:42 +0000
Message-ID: <322690.patch.235bacee2e99@nixpkgs.nixlore.dev>
In-Reply-To: <322690@nixpkgs.nixlore.dev>
References: <322690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322690/commits/235bacee2e99f2fea9ee9576bef76cec062038b3
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was hiding the assignment exit code, as reported by `shellcheck`:

> SC2155 (warning): Declare and assign separately to avoid masking return
> values.
---
 pkgs/applications/misc/jekyll/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/jekyll/update.sh b/pkgs/applications/misc/jekyll/update.sh
index 146d3888bdf3..798c7c9c37c4 100755
--- a/pkgs/applications/misc/jekyll/update.sh
+++ b/pkgs/applications/misc/jekyll/update.sh
@@ -3,7 +3,7 @@
 
 set -o errexit -o nounset
 
-readonly BASEDIR="$(dirname "$(readlink -f "$0")")"
+BASEDIR="$(dirname "$(readlink -f $0)")"
 
 for directory in "basic" "full"; do
   pushd "$BASEDIR/$directory"
