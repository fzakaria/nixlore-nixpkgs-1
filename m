From: "Valentin Brandl" <mail@vbrandl.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Use the same logic to retreive the commit date
Date: Sat, 16 Mar 2024 14:19:18 +0000
Message-ID: <296428.patch.42361fd8d90d@nixpkgs.nixlore.dev>
In-Reply-To: <296428@nixpkgs.nixlore.dev>
References: <296428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296428/commits/42361fd8d90df53b0b902c3f89f335bd0ae45828
X-GitHub-Login: vbrandl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/psst/update.sh | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/psst/update.sh b/pkgs/applications/audio/psst/update.sh
index 4b10ca373be3..4ffa9417f040 100755
--- a/pkgs/applications/audio/psst/update.sh
+++ b/pkgs/applications/audio/psst/update.sh
@@ -21,14 +21,11 @@ rev="$1"
 set -euo pipefail
 
 if [ -z "$rev" ]; then
-    response="$(wget -O- "${TOKEN_ARGS[@]}" "https://api.github.com/repos/jpochyla/psst/commits?per_page=1")"
-    rev="$(jq -r '.[0].sha' <<< "$response")"
-    date="$(jq -r '.[0].commit.author.date' <<< "$response" | cut -dT -f1)"
-else
-    response="$(wget -O- "${TOKEN_ARGS[@]}" "https://api.github.com/repos/jpochyla/psst/commits/$rev")"
-    date="$(jq -r '.commit.author.date' <<< "$response" | cut -dT -f1)"
+    rev="$(wget -O- "${TOKEN_ARGS[@]}" "https://api.github.com/repos/jpochyla/psst/commits?per_page=1" | jq -r '.[0].sha')"
 fi
 
+date="$(wget -O- "${TOKEN_ARGS[@]}" "https://api.github.com/repos/jpochyla/psst/commits/$rev" | jq -r '.commit.author.date' | cut -dT -f1)"
+
 version="unstable-$date"
 
 # Sources
