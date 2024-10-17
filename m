From: "Luis David Licea Torres" <luisliceatorres@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix package.json manual pages not being installed
Date: Thu, 17 Oct 2024 03:13:30 +0000
Message-ID: <349188.patch.1f5e069694a5@nixpkgs.nixlore.dev>
In-Reply-To: <349188@nixpkgs.nixlore.dev>
References: <349188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349188/commits/1f5e069694a5abc7f0b954318403dbaa926cba00
X-GitHub-Login: Luis-Licea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix incorrect jq data type comparison so that manual pages specified in an array in package.json get installed. The command `echo '[1.23,"abc",true,[],{},null]' | jq 'map(type)'` shows that "list" is not a data type, while "array" is.
---
 pkgs/by-name/no/nodejsInstallManuals/hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/nodejsInstallManuals/hook.sh b/pkgs/by-name/no/nodejsInstallManuals/hook.sh
index f0ff209c6226..5ae7907b4efe 100644
--- a/pkgs/by-name/no/nodejsInstallManuals/hook.sh
+++ b/pkgs/by-name/no/nodejsInstallManuals/hook.sh
@@ -8,7 +8,7 @@ nodejsInstallManuals() {
     while IFS= read -r man; do
         installManPage "$packageOut/$man"
     done < <(@jq@ --raw-output '(.man | type) as $typ | if $typ == "string" then .man
-        elif $typ == "list" then .man | join("\n")
+        elif $typ == "array" then .man | join("\n")
         elif $typ == "null" then empty
         else "invalid type " + $typ | halt_error end' "$packageJson")
 }
