From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/48] write-mirror-list: fix with __structuredAttrs
Date: Fri, 27 Oct 2023 11:33:58 +0000
Message-ID: <263773.patch.0cdaf48d964a@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773/commits/0cdaf48d964a674d8526893448b0d7556332506b
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/write-mirror-list.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchurl/write-mirror-list.sh b/pkgs/build-support/fetchurl/write-mirror-list.sh
index 2dabd2e722be..46da0a2bf720 100644
--- a/pkgs/build-support/fetchurl/write-mirror-list.sh
+++ b/pkgs/build-support/fetchurl/write-mirror-list.sh
@@ -1,3 +1,5 @@
+if [ -e "$NIX_ATTRS_SH_FILE" ]; then . "$NIX_ATTRS_SH_FILE"; elif [ -f .attrs.sh ]; then . .attrs.sh; fi
+
 source $stdenv/setup
 
 # !!! this is kinda hacky.
