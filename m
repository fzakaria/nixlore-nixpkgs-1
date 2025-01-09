From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart: make update script output in a formatted way
Date: Thu, 09 Jan 2025 19:06:27 +0000
Message-ID: <372460.patch.812fc9b0217a@nixpkgs.nixlore.dev>
In-Reply-To: <372460@nixpkgs.nixlore.dev>
References: <372460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372460/commits/812fc9b0217aa4c39efa4ba628bbb54a42a215ec
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dart/update.sh | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dart/update.sh b/pkgs/development/compilers/dart/update.sh
index 87f430cd5d2d..38940a696b19 100755
--- a/pkgs/development/compilers/dart/update.sh
+++ b/pkgs/development/compilers/dart/update.sh
@@ -17,8 +17,11 @@ SRC_FILE=$(mktemp)
 
 log "file to write is $SRC_FILE"
 
-PRELUDE="let version = \"$NEW_VER\"; in
-{ fetchurl }: {
+PRELUDE="let
+  version = \"$NEW_VER\";
+in
+{ fetchurl }:
+{
   versionUsed = version;"
 echo "$PRELUDE" > "$SRC_FILE"
 log "wrote prelude"
