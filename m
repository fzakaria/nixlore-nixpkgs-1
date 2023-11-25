From: "ivan770" <ivan@ivan770.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire: disable documentation search engine
Date: Sat, 25 Nov 2023 16:08:14 +0000
Message-ID: <269927.patch.3d45de4c7dc0@nixpkgs.nixlore.dev>
In-Reply-To: <269927@nixpkgs.nixlore.dev>
References: <269927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269927/commits/3d45de4c7dc0ace0660fc40632834a806b925846
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pipewire/0080-disable-doc-search.patch          | 13 +++++++++++++
 pkgs/development/libraries/pipewire/default.nix     |  3 +++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/libraries/pipewire/0080-disable-doc-search.patch

diff --git a/pkgs/development/libraries/pipewire/0080-disable-doc-search.patch b/pkgs/development/libraries/pipewire/0080-disable-doc-search.patch
new file mode 100644
index 000000000000..f7590be9098d
--- /dev/null
+++ b/pkgs/development/libraries/pipewire/0080-disable-doc-search.patch
@@ -0,0 +1,13 @@
+diff --git a/doc/Doxyfile.in b/doc/Doxyfile.in
+index 15f9ae1ba..91cbd379d 100644
+--- a/doc/Doxyfile.in
++++ b/doc/Doxyfile.in
+@@ -33,7 +33,7 @@ IGNORE_PREFIX          = pw_ \
+                          spa_ \
+                          SPA_
+ GENERATE_TREEVIEW      = YES
+-SEARCHENGINE           = YES
++SEARCHENGINE           = NO
+ GENERATE_LATEX         = NO
+ 
+ MACRO_EXPANSION        = YES
diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 3876a5c892a0..a3c4dae96c7c 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -105,6 +105,9 @@ let
       ./0060-libjack-path.patch
       # Move installed tests into their own output.
       ./0070-installed-tests-path.patch
+      # Disable documentation search due to reproducibility issues
+      # https://github.com/NixOS/nixpkgs/issues/230279
+      ./0080-disable-doc-search.patch
     ];
 
     strictDeps = true;
