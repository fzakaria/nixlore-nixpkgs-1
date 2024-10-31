From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mir.passthru.updateScript: Look at tags instead of releases
Date: Thu, 31 Oct 2024 21:36:45 +0000
Message-ID: <352718.patch.20851477dc07@nixpkgs.nixlore.dev>
In-Reply-To: <352718@nixpkgs.nixlore.dev>
References: <352718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352718/commits/20851477dc079363e5ee86af048226d3bfbdc6e3
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest hotfix wasn't pushed as a release.
---
 pkgs/servers/mir/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/mir/update.sh b/pkgs/servers/mir/update.sh
index bd969e9fceef..c018c6db7d2a 100755
--- a/pkgs/servers/mir/update.sh
+++ b/pkgs/servers/mir/update.sh
@@ -3,6 +3,6 @@
 
 set -eou pipefail
 
-version="$(curl --silent "https://api.github.com/repos/canonical/mir/releases" | jq '.[0].tag_name' --raw-output)"
+version="$(curl --silent "https://api.github.com/repos/canonical/mir/tags" | jq '.[0].name' --raw-output)"
 
 update-source-version mir "${version:1}" --file=./pkgs/servers/mir/default.nix
