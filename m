From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvlc: build reproducibly
Date: Mon, 07 Apr 2025 16:32:41 +0000
Message-ID: <396853.patch.62401333cb79@nixpkgs.nixlore.dev>
In-Reply-To: <396853@nixpkgs.nixlore.dev>
References: <396853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396853/commits/62401333cb7923dbae31fe213bddfdf0f3e0f0e5
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VLC generates a cache file of all available plugins at build time. It
previously listed them in filesystem iteration order, making the build
unreproducible. By sorting the plugins by path, determinism is restored.

Fixes: https://github.com/NixOS/nixpkgs/issues/393651
---
 .../vl/vlc/deterministic-plugin-cache.diff    | 28 +++++++++++++++++++
 pkgs/by-name/vl/vlc/package.nix               |  3 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/vl/vlc/deterministic-plugin-cache.diff

diff --git a/pkgs/by-name/vl/vlc/deterministic-plugin-cache.diff b/pkgs/by-name/vl/vlc/deterministic-plugin-cache.diff
new file mode 100644
index 000000000000..becb547c1c39
--- /dev/null
+++ b/pkgs/by-name/vl/vlc/deterministic-plugin-cache.diff
@@ -0,0 +1,28 @@
+diff --git a/src/modules/bank.c b/src/modules/bank.c
+index 52037d5b59..c94e71fef9 100644
+--- a/src/modules/bank.c
++++ b/src/modules/bank.c
+@@ -461,6 +461,11 @@ static void AllocatePluginDir (module_bank_t *bank, unsigned maxdepth,
+     closedir (dh);
+ }
+ 
++static int plugin_cmp(const void *first, const void *second)
++{
++    return strcmp((*(vlc_plugin_t **) first)->path, (*(vlc_plugin_t **) second)->path);
++}
++
+ /**
+  * Scans for plug-ins within a file system hierarchy.
+  * \param path base directory to browse
+@@ -500,8 +505,10 @@ static void AllocatePluginPath(vlc_object_t *obj, const char *path,
+             vlc_plugin_store(plugin);
+     }
+ 
+-    if (mode & CACHE_WRITE_FILE)
++    if (mode & CACHE_WRITE_FILE) {
++        qsort(bank.plugins, bank.size, sizeof(vlc_plugin_t *), plugin_cmp);
+         CacheSave(obj, path, bank.plugins, bank.size);
++    }
+ 
+     free(bank.plugins);
+ }
diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 38bb14b8b89c..6bfb919b9307 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -245,6 +245,9 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://code.videolan.org/videolan/vlc/-/commit/ba5dc03aecc1d96f81b76838f845ebde7348cf62.diff";
       hash = "sha256-s6AI9O0V3AKOyw9LbQ9CgjaCi5m5+nLacKNLl5ZLC6Q=";
     })
+    # make the plugins.dat file generation reproducible
+    # upstream merge request: https://code.videolan.org/videolan/vlc/-/merge_requests/7149
+    ./deterministic-plugin-cache.diff
   ];
 
   postPatch =
