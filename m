From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/26] pkgs/top-level/nohydra/instantiate.sh: dont attempt to build unfree software, most of it is broken
Date: Thu, 23 Nov 2023 09:36:12 +0000
Message-ID: <269403.patch.c4b7e899f2b5@nixpkgs.nixlore.dev>
In-Reply-To: <269403@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403/commits/c4b7e899f2b5427924c5f43e5319c8790d694f6d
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
 
