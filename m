From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ofono: Fix patch to work under GCC 14
Date: Tue, 24 Dec 2024 22:07:03 +0000
Message-ID: <368014.patch.4468ece95ce6@nixpkgs.nixlore.dev>
In-Reply-To: <368014@nixpkgs.nixlore.dev>
References: <368014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368014/commits/4468ece95ce6e30c377cc663aaab008437390e0b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ofono/0001-Search-connectors-in-OFONO_PLUGIN_PATH.patch   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/of/ofono/0001-Search-connectors-in-OFONO_PLUGIN_PATH.patch b/pkgs/by-name/of/ofono/0001-Search-connectors-in-OFONO_PLUGIN_PATH.patch
index c1174e1093a8..8756816c3fc7 100644
--- a/pkgs/by-name/of/ofono/0001-Search-connectors-in-OFONO_PLUGIN_PATH.patch
+++ b/pkgs/by-name/of/ofono/0001-Search-connectors-in-OFONO_PLUGIN_PATH.patch
@@ -26,7 +26,7 @@ index 924a45ec..f05055c3 100644
 -	gchar **excludes = NULL;
 -	GSList *list;
 -	GDir *dir;
-+static handle_dir(const gchar *plugin_path, const gchar **patterns, const gchar **excludes) {
++static void handle_dir(gchar *plugin_path, gchar **patterns, gchar **excludes) {
  	const gchar *file;
  	gchar *filename;
 -	unsigned int i;
@@ -105,7 +105,7 @@ index 924a45ec..f05055c3 100644
 +		plugin_path_list = g_strsplit (plugin_path, G_SEARCHPATH_SEPARATOR_S, 0);
 +
 +		for (i = 0; plugin_path_list[i]; i++) {
-+			handle_dir(plugin_path_list, patterns, excludes);
++			handle_dir(plugin_path_list[i], patterns, excludes);
 +		}
 +
 +		g_strfreev(plugin_path_list);
