From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn-berry: fix update script
Date: Thu, 17 Apr 2025 15:07:34 +0000
Message-ID: <399488.patch.8ab65626efbe@nixpkgs.nixlore.dev>
In-Reply-To: <399488@nixpkgs.nixlore.dev>
References: <399488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399488/commits/8ab65626efbe57d433bc9e0ba152317e11709556
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The attribute names are called yarn-berry_3 and yarn-berry_4 now.
---
 pkgs/by-name/ya/yarn-berry/update.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yarn-berry/update.sh b/pkgs/by-name/ya/yarn-berry/update.sh
index f2b09077c2cc..60c73bc0d3f3 100755
--- a/pkgs/by-name/ya/yarn-berry/update.sh
+++ b/pkgs/by-name/ya/yarn-berry/update.sh
@@ -19,5 +19,5 @@ EOF
 version=$(jq -r "[.data.repository.tag.nodes[].name | select(contains(\"-\")|not)] | max_by(split(\".\") | map(tonumber))" <<< "$payload")
 version3=$(jq -r "[.data.repository.tag.nodes[].name | select(contains(\"-\")|not)] | map(select(. < \"4.0.0\")) | sort | last" <<< "$payload")
 
-update-source-version yarn-berry4 "$version" --version-key="version_4"
-update-source-version yarn-berry3 "$version3" --version-key="version_3"
+update-source-version yarn-berry_4 "$version" --version-key="version_4"
+update-source-version yarn-berry_3 "$version3" --version-key="version_3"
