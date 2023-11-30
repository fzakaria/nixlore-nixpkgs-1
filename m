From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] pkgs/top-level/nohydra/instantiate.sh: dont attempt to build unfree software, most of it is broken
Date: Thu, 30 Nov 2023 04:14:03 +0000
Message-ID: <271101.patch.53e4504fd91c@nixpkgs.nixlore.dev>
In-Reply-To: <271101@nixpkgs.nixlore.dev>
References: <271101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271101/commits/53e4504fd91c256f2e2ed533ed1d5b2680b12219
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/nohydra/instantiate.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/nohydra/instantiate.sh b/pkgs/top-level/nohydra/instantiate.sh
index 3091a7260e3d..437a461aaeb8 100755
--- a/pkgs/top-level/nohydra/instantiate.sh
+++ b/pkgs/top-level/nohydra/instantiate.sh
@@ -7,7 +7,6 @@
 TMPFILE=$(mktemp)
 nix-instantiate --impure --json --strict --eval pkgs/top-level/nohydra -A uninstantiated-attrpaths | jq -r '.[]' > $TMPFILE
 
-export NIXPKGS_ALLOW_UNFREE=1
 export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1
 export NIXPKGS_ALLOW_INSECURE=1
 
