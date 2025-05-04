From: "Anderson Torres" <anderson.torres.8519@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ci: use more robust directory detection in Bash scripts
Date: Sun, 04 May 2025 23:07:19 +0000
Message-ID: <404239.patch.bbdd9484a24a@nixpkgs.nixlore.dev>
In-Reply-To: <404239@nixpkgs.nixlore.dev>
References: <404239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404239/commits/bbdd9484a24aa0e3c64fefbdf37f20cf2ef7abc3
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/nixpkgs-vet/update-pinned-tool.sh | 4 ++--
 ci/update-pinned-nixpkgs.sh          | 5 ++---
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/ci/nixpkgs-vet/update-pinned-tool.sh b/ci/nixpkgs-vet/update-pinned-tool.sh
index 78a9ae2411b8..3062a78981ed 100755
--- a/ci/nixpkgs-vet/update-pinned-tool.sh
+++ b/ci/nixpkgs-vet/update-pinned-tool.sh
@@ -5,10 +5,10 @@ set -o pipefail -o errexit -o nounset
 
 trace() { echo >&2 "$@"; }
 
-SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
 
 repository=NixOS/nixpkgs-vet
-pin_file=$SCRIPT_DIR/pinned-version.txt
+pin_file=${SCRIPT_DIRECTORY}/pinned-version.txt
 
 trace -n "Fetching latest release of $repository.. "
 latestRelease=$(curl -sSfL \
diff --git a/ci/update-pinned-nixpkgs.sh b/ci/update-pinned-nixpkgs.sh
index d44b59d80ede..45f358eff992 100755
--- a/ci/update-pinned-nixpkgs.sh
+++ b/ci/update-pinned-nixpkgs.sh
@@ -3,12 +3,11 @@
 
 set -euo pipefail
 
-# https://stackoverflow.com/a/246128
-SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
+SCRIPT_DIRECTORY=$(cd "$(dirname "${BASH_SOURCE[0]}")"; cd -P "$(dirname "$(readlink "${BASH_SOURCE[0]}" || echo .)")"; pwd)
 
 repo=https://github.com/nixos/nixpkgs
 branch=nixpkgs-unstable
-file=$SCRIPT_DIR/pinned-nixpkgs.json
+file=${SCRIPT_DIRECTORY}/pinned-nixpkgs.json
 
 defaultRev=$(git ls-remote "$repo" refs/heads/"$branch" | cut -f1)
 rev=${1:-$defaultRev}
