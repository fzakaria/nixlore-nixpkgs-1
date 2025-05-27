From: =?utf-8?q?Alejandro_S=C3=A1nchez_Medina?= <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] doc: point manual contributing guides to devmode's README
Date: Tue, 27 May 2025 08:05:14 +0000
Message-ID: <411326.patch.6169bb8f6c4d@nixpkgs.nixlore.dev>
In-Reply-To: <411326@nixpkgs.nixlore.dev>
References: <411326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411326/commits/6169bb8f6c4d527a110a3ae187598ad8d5f2a581
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's quite a bit of pingpong redirection with Nixpkgs and NixOS
manual utilities. Since devmode was lacking a README, the descriptive
text is moved there and it's referenced by both manuals.

Co-authored-by: Valentin Gagarin <valentin.gagarin@tweag.io>
---
 doc/README.md                                           | 6 +-----
 nixos/doc/manual/contributing-to-this-manual.chapter.md | 4 +++-
 nixos/doc/manual/redirects.json                         | 3 +++
 pkgs/by-name/de/devmode/README.md                       | 6 ++++++
 4 files changed, 13 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/de/devmode/README.md

diff --git a/doc/README.md b/doc/README.md
index 029db7eabc7f..352952c9fe9b 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -56,11 +56,7 @@ Make sure that your local files aren't added to Git history by adding the follow
 
 #### `devmode`
 
-The shell in the manual source directory makes available a command, `devmode`.
-It is a daemon, that:
-1. watches the manual's source for changes and when they occur — rebuilds
-2. HTTP serves the manual, injecting a script that triggers reload on changes
-3. opens the manual in the default browser
+Use [`devmode`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/de/devmode/README.md) for a live preview when editing the manual.
 
 ### Testing redirects
 
diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
index a78a136becca..b87540d0e0e9 100644
--- a/nixos/doc/manual/contributing-to-this-manual.chapter.md
+++ b/nixos/doc/manual/contributing-to-this-manual.chapter.md
@@ -37,7 +37,9 @@ Make sure that your local files aren't added to Git history by adding the follow
 /**/.direnv
 ```
 
-You might want to also use [`devmode`](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#devmode) while editing the manual.
+### `devmode` {#sec-contributing-devmode}
+
+Use [`devmode`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/de/devmode/README.md) to hot reload updates to the manual.
 
 ## Testing redirects {#sec-contributing-redirects}
 
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index bde64c2c14e8..8229b74362e3 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -86,6 +86,9 @@
   "sec-contributing-development-env": [
     "index.html#sec-contributing-development-env"
   ],
+  "sec-contributing-devmode": [
+    "index.html#sec-contributing-devmode"
+  ],
   "sec-mattermost": [
     "index.html#sec-mattermost"
   ],
diff --git a/pkgs/by-name/de/devmode/README.md b/pkgs/by-name/de/devmode/README.md
new file mode 100644
index 000000000000..506474769004
--- /dev/null
+++ b/pkgs/by-name/de/devmode/README.md
@@ -0,0 +1,6 @@
+# `devmode`
+
+`devmode` is a daemon, that:
+1. watches the manual's source for changes and when they occur — rebuilds
+2. HTTP serves the manual, injecting a script that triggers reload on changes
+3. opens the manual in the default browser
