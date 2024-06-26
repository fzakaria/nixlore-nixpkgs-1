From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] jekyll: Quote variable dereferencing
Date: Wed, 26 Jun 2024 17:08:41 +0000
Message-ID: <322690.patch.9b78c3760a56@nixpkgs.nixlore.dev>
In-Reply-To: <322690@nixpkgs.nixlore.dev>
References: <322690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322690/commits/9b78c3760a564141e9f8d836748db9db3975cad2
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per `shellcheck`:

> SC2086 (info): Double quote to prevent globbing and word splitting.
---
 pkgs/applications/misc/jekyll/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/jekyll/update.sh b/pkgs/applications/misc/jekyll/update.sh
index 5eb20a042b3c..146d3888bdf3 100755
--- a/pkgs/applications/misc/jekyll/update.sh
+++ b/pkgs/applications/misc/jekyll/update.sh
@@ -3,7 +3,7 @@
 
 set -o errexit -o nounset
 
-readonly BASEDIR="$(dirname $(readlink -f $0))"
+readonly BASEDIR="$(dirname "$(readlink -f "$0")")"
 
 for directory in "basic" "full"; do
   pushd "$BASEDIR/$directory"
