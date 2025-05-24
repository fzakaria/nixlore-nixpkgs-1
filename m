From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] signal-desktop-bin: adjust update-script for aarch64-linux The COPR build adds `-1` to it's build version. This removes it to match our versioning format.
Date: Sat, 24 May 2025 23:45:32 +0000
Message-ID: <410662.patch.83c363e01aef@nixpkgs.nixlore.dev>
In-Reply-To: <410662@nixpkgs.nixlore.dev>
References: <410662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410662/commits/83c363e01aefd51eee716837b8e831d64cf09327
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f36c564937b99661a74e2343b4291043b33079a7)
---
 pkgs/by-name/si/signal-desktop-bin/update.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/signal-desktop-bin/update.sh b/pkgs/by-name/si/signal-desktop-bin/update.sh
index cca3e29ae12c..3205a41a1abf 100755
--- a/pkgs/by-name/si/signal-desktop-bin/update.sh
+++ b/pkgs/by-name/si/signal-desktop-bin/update.sh
@@ -15,6 +15,7 @@ latestBuildInfoAarch64=$(curl \
   | jq '.builds.latest_succeeded')
 latestBuildAarch64=$(jq '.id' <<< $latestBuildInfoAarch64)
 latestVersionAarch64=$(jq -r '.source_package.version' <<< $latestBuildInfoAarch64)
+latestPrettyVersionAarch64="${latestVersionAarch64%-*}"
 
 echo "Updating signal-desktop for x86_64-linux"
 update-source-version signal-desktop-bin "$latestVersion" \
@@ -22,7 +23,7 @@ update-source-version signal-desktop-bin "$latestVersion" \
   --file="$SCRIPT_DIR/signal-desktop.nix"
 
 echo "Updating signal-desktop for aarch64-linux"
-update-source-version signal-desktop-bin "$latestVersionAarch64" "" \
+update-source-version signal-desktop-bin "$latestPrettyVersionAarch64" "" \
   "https://download.copr.fedorainfracloud.org/results/useidel/signal-desktop/fedora-42-aarch64/$(printf "%08d" $latestBuildAarch64)-signal-desktop/signal-desktop-$latestVersionAarch64.fc42.aarch64.rpm" \
   --system=aarch64-linux \
   --file="$SCRIPT_DIR/signal-desktop-aarch64.nix"
