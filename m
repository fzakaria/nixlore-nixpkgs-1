From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dotnet: allow update.sh to be run from root
Date: Mon, 15 Apr 2024 23:14:31 +0000
Message-ID: <304385.patch.5ad4b8b068cd@nixpkgs.nixlore.dev>
In-Reply-To: <304385@nixpkgs.nixlore.dev>
References: <304385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304385/commits/5ad4b8b068cde9f4a595886150ab3e48acf12e01
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/update.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
index 1b5d50945561..fbcbd84bf9f6 100755
--- a/pkgs/development/compilers/dotnet/update.sh
+++ b/pkgs/development/compilers/dotnet/update.sh
@@ -1,9 +1,11 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=../../../../. -i bash -p curl jq nix gnused
+#!nix-shell -I nixpkgs=./. -i bash -p curl jq nix gnused
 # shellcheck shell=bash
 
 set -Eeuo pipefail
 
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
 release () {
   local content="$1"
   local version="$2"
