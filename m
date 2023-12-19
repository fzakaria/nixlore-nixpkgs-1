From: "Alvar Penning" <post@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claws-mail: ensure latest plugins are used
Date: Tue, 19 Dec 2023 22:22:37 +0000
Message-ID: <275520.patch.640952e01347@nixpkgs.nixlore.dev>
In-Reply-To: <275520@nixpkgs.nixlore.dev>
References: <275520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275520/commits/640952e0134773436c1b276f2b248679868fad9b
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our claws-mail package contains all built plugins next to the (already
wrapped) claws-mail binary.

The user's `~/.claws-mail/clawsrc` configuration file is being generated
through Claws Mail's GUI and might references the loaded plugins by
their full path. Please note, older versions of Claws Mail seems to have
written only the plugin's basename to the config.

After a package update, the new claws-mail binary will be used, but the
configuration might still points to the old plugins by their absolute
path. This will result in either outdated and potentially vulnerable
plugins being loaded or Claws Mail complaining about their absence after
the Nix Store was cleaned by its Garbage Collection.

This patch uses the already implemented `plugin_load_in_default_dir`
function from Claws Mail when loading the plugins from the
configuration file. By doing so, Claws Mail looks for a plugin with the
basename from the configuration in the current plugin directory.

Testing this with different configurations seems to work.

Loading the valid plugin `pgpcore.so` specified in any of the following
variants succeeded with the same debug log below.
- Base name- `pgpcore.so`
- Correct absolute path: `/nix/store/rk7yfmmsac6lll1qdl6vlxyamhnl9cpy-claws-mail-4.2.0/lib/claws-mail/plugins/pgpcore.so`
- Outdated absolute path: `/nix/store/2wkg13m98n59sh5m9x8757x5c3ka49cn-claws-mail-4.2.0/lib/claws-mail/plugins/pgpcore.so`
- Invalid absolute path: `/nix/store/AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA-claws-mail-4.2.0/lib/claws-mail/plugins/pgpcore.so`

The debug output was always:
> plugin.c:390:trying to load pgpcore.so in default plugin directory /nix/store/rk7yfmmsac6lll1qdl6vlxyamhnl9cpy-claws-mail-4.2.0/lib/claws-mail/plugins/
> plugin.c:454:trying to load `/nix/store/rk7yfmmsac6lll1qdl6vlxyamhnl9cpy-claws-mail-4.2.0/lib/claws-mail/plugins/pgpcore.so'
> [...]
> plugin.c:528:Plugin PGP/Core (from file /nix/store/rk7yfmmsac6lll1qdl6vlxyamhnl9cpy-claws-mail-4.2.0/lib/claws-mail/plugins/pgpcore.so) loaded

However, specifying an absent plugin, e.g., `pgpgore.so`, will result in
silently aborting the loading procedure, as Claws Mail would do without
the patch.
---
 .../networking/mailreaders/claws-mail/default.nix   |  1 +
 .../claws-mail/plugin-load-in-default-dir.patch     | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/applications/networking/mailreaders/claws-mail/plugin-load-in-default-dir.patch

diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
index 51f6eeacd1be..3fc1c8680661 100644
--- a/pkgs/applications/networking/mailreaders/claws-mail/default.nix
+++ b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
@@ -107,6 +107,7 @@ in stdenv.mkDerivation rec {
 
   patches = [
     ./mime.patch
+    ./plugin-load-in-default-dir.patch
   ];
 
   preConfigure = ''
diff --git a/pkgs/applications/networking/mailreaders/claws-mail/plugin-load-in-default-dir.patch b/pkgs/applications/networking/mailreaders/claws-mail/plugin-load-in-default-dir.patch
new file mode 100644
index 000000000000..a80b110a227e
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/claws-mail/plugin-load-in-default-dir.patch
@@ -0,0 +1,13 @@
+diff --git a/src/common/plugin.c b/src/common/plugin.c
+index 47557d735..03471e805 100644
+--- a/src/common/plugin.c
++++ b/src/common/plugin.c
+@@ -617,7 +617,7 @@ void plugin_load_all(const gchar *type)
+ 		g_strstrip(buf);
+ 		replace_old_plugin_name(buf);
+ 
+-		if ((buf[0] != '\0') && (plugin_load(buf, &error) == NULL)) {
++		if ((buf[0] != '\0') && (plugin_load_in_default_dir(buf, &error) == NULL)) {
+ 			g_warning("plugin loading error: %s", error);
+ 			g_free(error);
+ 		}							
