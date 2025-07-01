From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pcsx2: switch updater to stable versions
Date: Tue, 01 Jul 2025 15:16:27 +0000
Message-ID: <421529.patch.84a45f5bb29f@nixpkgs.nixlore.dev>
In-Reply-To: <421529@nixpkgs.nixlore.dev>
References: <421529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421529/commits/84a45f5bb29fef92c1db9e5faa3798d7ba35f139
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/pc/pcsx2/update.sh | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pc/pcsx2/update.sh b/pkgs/by-name/pc/pcsx2/update.sh
index 0191e7dc8ada..07203fd80e2a 100755
--- a/pkgs/by-name/pc/pcsx2/update.sh
+++ b/pkgs/by-name/pc/pcsx2/update.sh
@@ -1,12 +1,16 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash nix-update common-updater-scripts coreutils
+#!nix-shell -i bash -p bash nix-update common-updater-scripts coreutils jq
 
 set -ex
 
-latestRev=`git ls-remote -b https://github.com/PCSX2/pcsx2_patches main | cut -f1`
+latestPatchesRev=`git ls-remote -b https://github.com/PCSX2/pcsx2_patches main | cut -f1`
 
 update-source-version pcsx2 \
   --ignore-same-version \
-  --rev=$latestRev \
+  --rev=$latestPatchesRev \
   --source-key=pcsx2_patches
-nix-update --version=unstable pcsx2
+
+latestVersion="`curl "https://api.github.com/repos/PCSX2/pcsx2/releases/latest" \
+  | jq -r ".tag_name[1:]"`"
+
+nix-update pcsx2 --version=$latestVersion
