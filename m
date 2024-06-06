From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rewind-ai: init at 1.5284-15284.1-dcd0176-20240504
Date: Thu, 06 Jun 2024 08:30:02 +0000
Message-ID: <315953.r2101230226@nixpkgs.nixlore.dev>
In-Reply-To: <315953@nixpkgs.nixlore.dev>
References: <315953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315953#pullrequestreview-2101230226
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a few minor comments:

- using `finalAttrs.pname` in the script is not correct as the package attribute name and paths will not change if pname is overridden, which will then cause things to break.
- the attriburtes parts, build_number and commit_hash don't need to be part of the derivation
- xmlstarlet can extract values from the xml using a path which can be easier to read then regular expressions
- awk can be used to get the commitHash from the url by splitting the url at `-` and `.` and taking the 2nd to last entry
- i am not sure, but i don't think there is a guarantee that the update script will run at the root of nixpkgs

suggested-changes.diff
```diff
diff --git a/pkgs/by-name/re/rewind-ai/package.nix b/pkgs/by-name/re/rewind-ai/package.nix
index f77230cc5f2b..e112909131f9 100644
--- a/pkgs/by-name/re/rewind-ai/package.nix
+++ b/pkgs/by-name/re/rewind-ai/package.nix
@@ -3,10 +3,10 @@
   stdenvNoCC,
   fetchzip,
   writeShellApplication,
-  curl,
-  gnugrep,
-  gnused,
   common-updater-scripts,
+  curl,
+  gawk,
+  xmlstarlet,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -17,16 +17,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   # dcd0176 (commit hash)
   # 20240504 (pub date)
   version = "1.5284-15284.1-dcd0176-20240504";
-  parts = lib.filter (part: part != "") (
-    lib.concatLists (
-      map (part: if builtins.isList part then part else [ part ]) (builtins.split "-" finalAttrs.version)
-    )
-  );
-  build_number = builtins.elemAt finalAttrs.parts 1;
-  commit_hash = builtins.elemAt finalAttrs.parts 2;
 
   src = fetchzip {
-    url = "https://updates.rewind.ai/builds/main/b${finalAttrs.build_number}-main-${finalAttrs.commit_hash}.zip";
+    url = let
+      buildNumber = lib.elemAt (lib.splitString "-" finalAttrs.version) 1;
+      commitHash  = lib.elemAt (lib.splitString "-" finalAttrs.version) 2;
+    in
+      "https://updates.rewind.ai/builds/main/b${buildNumber}-main-${commitHash}.zip";
     hash = "sha256-Y7iAYHH/msZoXFzAZHJb6YoDz5fwMPHJx1kg7TqP5Gw=";
   };
 
@@ -44,27 +41,31 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   # Wait at least 3 days since the last pub_date (you will find the date at the end of the version number)
   # Example: 20240504 would be 2024/05/04, and that would mean that we want to check no earlier than on 2024/05/07 for any updates
   passthru.updateScript = lib.getExe (writeShellApplication {
-    name = "${finalAttrs.pname}-update-script";
+    name = "rewind-ai-update-script";
     runtimeInputs = [
-      curl
-      gnugrep
-      gnused
       common-updater-scripts
+      curl
+      gawk
+      xmlstarlet
     ];
     text = ''
+      xml_get () {
+          echo "$update_xml" | xmlstarlet sel -t -v "$1"
+      }
+
       update_url="https://updates.rewind.ai/appcasts/main.xml"
 
       update_xml=$(curl -s "$update_url")
 
-      version_base=$(echo "$update_xml" | grep -oP '(?<=<sparkle:shortVersionString>)[^<]+')
-      url=$(echo "$update_xml" | grep -oP '(?<=enclosure url=").+?(?=")')
-      pub_date=$(echo "$update_xml" | grep -oP '(?<=<pubDate>)[^<]+')
-      commit_id=$(echo "$url" | sed -n 's~.*/b[0-9.]*-main-\([a-zA-Z0-9._-]*\)\.zip~\1~p')
-      build_number=$(echo "$url" | sed -n 's~.*/b\([0-9.]*\)-main-.*\.zip~\1~p')
+      version_base=$(xml_get "/rss/channel/item/sparkle:shortVersionString")
+      url=$(xml_get "/rss/channel/item/enclosure/@url")
+      pub_date=$(xml_get "/rss/channel/item/pubDate")
+      commit_id=$(echo "$url" | awk -F '-|\\.' '{ print $(NF - 1) }')
+      build_number=$(xml_get "/rss/channel/item/sparkle:version")
       formatted_pub_date=$(date -d "$pub_date" +"%Y%m%d")
 
       full_version="''${version_base}-''${build_number}-''${commit_id}-''${formatted_pub_date}"
-      update-source-version "${finalAttrs.pname}" "$full_version" --version-key=version --file=./pkgs/by-name/re/${finalAttrs.pname}/package.nix --print-changes
+      update-source-version "rewind-ai" "$full_version" --version-key=version --file=./pkgs/by-name/re/rewind-ai/package.nix --print-changes
     '';
   });
 
```
