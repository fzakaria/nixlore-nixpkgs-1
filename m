From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: Fix broken -I option
Date: Tue, 15 Oct 2024 21:00:51 +0000
Message-ID: <348886.patch.42a12a0551a5@nixpkgs.nixlore.dev>
In-Reply-To: <348886@nixpkgs.nixlore.dev>
References: <348886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348886/commits/42a12a0551a59ec1ad09d87d70b1dcabb323f92d
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 617a1a6e5778df81efceffa656988e38bd293b1c (#341402) broke this.

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 698fb4192252..13bf60dfb1b7 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -102,11 +102,11 @@ while [ "$#" -gt 0 ]; do
       --use-substitutes|--substitute-on-destination|-s)
         copyFlags+=("-s")
         ;;
-      --builders)
+      -I|--builders)
         j="$1"; shift 1
         extraBuildFlags+=("$i" "$j")
         ;;
-      --I|--max-jobs|-j|--cores|--log-format)
+      --max-jobs|-j|--cores|--log-format)
         j="$1"; shift 1
         extraBuildFlags+=("$i" "$j")
         copyFlags+=("$i" "$j")
