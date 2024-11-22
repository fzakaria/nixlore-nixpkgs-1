From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] add actionlint script
Date: Fri, 22 Nov 2024 07:38:19 +0000
Message-ID: <358087.patch.eeb87082a9c5@nixpkgs.nixlore.dev>
In-Reply-To: <358087@nixpkgs.nixlore.dev>
References: <358087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358087/commits/eeb87082a9c5cd3eb72ecde71a06831256ef748b
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/lint-actions.sh | 7 +++++++
 1 file changed, 7 insertions(+)
 create mode 100755 .github/workflows/lint-actions.sh

diff --git a/.github/workflows/lint-actions.sh b/.github/workflows/lint-actions.sh
new file mode 100755
index 000000000000..43d6e801caf6
--- /dev/null
+++ b/.github/workflows/lint-actions.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash actionlint shellcheck -I nixpkgs=../..
+set -euo pipefail
+
+SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
+cd "$SCRIPT_DIR/../.."
+actionlint
