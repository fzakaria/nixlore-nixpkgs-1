From: "Luis David Licea Torres" <luislicea@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add functionality to read directories.man from package.json
Date: Thu, 17 Oct 2024 03:13:31 +0000
Message-ID: <349188.patch.4e75a40cd68d@nixpkgs.nixlore.dev>
In-Reply-To: <349188@nixpkgs.nixlore.dev>
References: <349188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349188/commits/4e75a40cd68d7ec70e35895c5c2824d2af74ca3c
X-GitHub-Login: Luis-Licea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to
https://docs.npmjs.com/cli/v10/configuring-npm/package-json#directoriesman
the value directories.man points to a folder that is full of man pages
and should be used to generate a "man" array by walking the folder.
---
 pkgs/by-name/no/nodejsInstallManuals/hook.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/no/nodejsInstallManuals/hook.sh b/pkgs/by-name/no/nodejsInstallManuals/hook.sh
index 5ae7907b4efe..ea3fa2ed7bdd 100644
--- a/pkgs/by-name/no/nodejsInstallManuals/hook.sh
+++ b/pkgs/by-name/no/nodejsInstallManuals/hook.sh
@@ -5,6 +5,11 @@ nodejsInstallManuals() {
 
     local -r packageOut="$out/lib/node_modules/$(@jq@ --raw-output '.name' package.json)"
 
+    local -r manualsDirectory=$(@jq@ --raw-output .directories.man "$packageJson")
+    if [[ $manualsDirectory != null ]]; then
+        installManPage "$packageOut/$manualsDirectory"/*
+    fi
+
     while IFS= read -r man; do
         installManPage "$packageOut/$man"
     done < <(@jq@ --raw-output '(.man | type) as $typ | if $typ == "string" then .man
