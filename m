From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] zram-generator: use latest tags instead of release in update script
Date: Thu, 28 Nov 2024 13:50:19 +0000
Message-ID: <359850.patch.f8d32a0023f4@nixpkgs.nixlore.dev>
In-Reply-To: <359850@nixpkgs.nixlore.dev>
References: <359850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359850/commits/f8d32a0023f4a030f8357402ba0c89e05676aa79
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/zram-generator/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/zram-generator/update.sh b/pkgs/tools/system/zram-generator/update.sh
index bd10e19631a9..eae3c3dce27d 100755
--- a/pkgs/tools/system/zram-generator/update.sh
+++ b/pkgs/tools/system/zram-generator/update.sh
@@ -4,7 +4,7 @@
 
 set -euo pipefail
 
-version=$(curl -s https://api.github.com/repos/systemd/zram-generator/releases/latest | jq -r .tag_name)
+version=$(curl -s https://api.github.com/repos/systemd/zram-generator/tags | jq -r '.[0].name')
 update-source-version zram-generator "${version#v}"
 
 tmp=$(mktemp -d)
