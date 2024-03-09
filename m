From: "ralismark" <13449732+ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glib: add GSETTINGS_SCHEMAS_PATH to XDG_DATA_DIRS
Date: Sat, 09 Mar 2024 03:33:56 +0000
Message-ID: <294411.patch.e87a986be172@nixpkgs.nixlore.dev>
In-Reply-To: <294411@nixpkgs.nixlore.dev>
References: <294411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294411/commits/e87a986be17240b3a38b992de64751c6e5f3610a
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glib/setup-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/glib/setup-hook.sh b/pkgs/development/libraries/glib/setup-hook.sh
index 8ead5510ec4f..f0ca2298290f 100644
--- a/pkgs/development/libraries/glib/setup-hook.sh
+++ b/pkgs/development/libraries/glib/setup-hook.sh
@@ -3,6 +3,7 @@ make_glib_find_gsettings_schemas() {
     for maybe_dir in "$1"/share/gsettings-schemas/*; do
         if [[ -d "$maybe_dir/glib-2.0/schemas" ]]; then
             addToSearchPath GSETTINGS_SCHEMAS_PATH "$maybe_dir"
+            addToSearchPath XDG_DATA_DIRS "$maybe_dir" # for nix develop shells
         fi
     done
 }
