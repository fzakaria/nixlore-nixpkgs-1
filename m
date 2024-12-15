From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glances: fix traceback on startup
Date: Sun, 15 Dec 2024 19:00:45 +0000
Message-ID: <365414.patch.fb8d7f095d6b@nixpkgs.nixlore.dev>
In-Reply-To: <365414@nixpkgs.nixlore.dev>
References: <365414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365414/commits/fb8d7f095d6b3912a0053ee36f9d46f128f92218
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Traceback (most recent call last):
File
"/nix/store/857bk3bj8pg8jvvz7nikmxcqxvnz8k7r-glances-4.2.1/bin/.glances-wrapped",
line 9, in <module>
sys.exit(main())
^^^^^^
File
"/nix/store/857bk3bj8pg8jvvz7nikmxcqxvnz8k7r-glances-4.2.1/lib/python3.12/site-packages/glances/__init__.py",
line 173, in main
start(config=core.get_config(), args=core.get_args())
File
"/nix/store/857bk3bj8pg8jvvz7nikmxcqxvnz8k7r-glances-4.2.1/lib/python3.12/site-packages/glances/__init__.py",
line 121, in start
mode.serve_forever()
File
"/nix/store/857bk3bj8pg8jvvz7nikmxcqxvnz8k7r-glances-4.2.1/lib/python3.12/site-packages/glances/standalone.py",
line 186, in serve_forever
while self.__serve_once():
^^^^^^^^^^^^^^^^^^^
File
"/nix/store/857bk3bj8pg8jvvz7nikmxcqxvnz8k7r-glances-4.2.1/lib/python3.12/site-packages/glances/standalone.py",
line 158, in __serve_once
ret = not self.screen.update(self.stats, duration=adapted_refresh)
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
File
"/nix/store/857bk3bj8pg8jvvz7nikmxcqxvnz8k7r-glances-4.2.1/lib/python3.12/site-packages/glances/outputs/glances_curses.py",
line 1099, in update
self.flush(stats, cs_status=cs_status)
File
"/nix/store/857bk3bj8pg8jvvz7nikmxcqxvnz8k7r-glances-4.2.1/lib/python3.12/site-packages/glances/outputs/glances_curses.py",
line 1080, in flush
self.display(stats, cs_status=cs_status)
File
"/nix/store/857bk3bj8pg8jvvz7nikmxcqxvnz8k7r-glances-4.2.1/lib/python3.12/site-packages/glances/outputs/glances_curses.py",
line 521, in display
__stat_display = self.__get_stat_display(stats, layer=cs_status)
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
File
"/nix/store/857bk3bj8pg8jvvz7nikmxcqxvnz8k7r-glances-4.2.1/lib/python3.12/site-packages/glances/outputs/glances_curses.py",
line 497, in __get_stat_display
ret[p] = stats.get_plugin(p).get_stats_display(args=self.args,
max_width=plugin_max_width)
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
File
"/nix/store/857bk3bj8pg8jvvz7nikmxcqxvnz8k7r-glances-4.2.1/lib/python3.12/site-packages/glances/plugins/plugin/model.py",
line 892, in get_stats_display
ret = {'display': display_curse, 'msgdict': self.msg_curse(args,
max_width=max_width), 'align': align_curse}
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
File
"/nix/store/857bk3bj8pg8jvvz7nikmxcqxvnz8k7r-glances-4.2.1/lib/python3.12/site-packages/glances/plugins/network/__init__.py",
line 308, in msg_curse
tx = self.auto_unit(int(i['bytes_sent_rate_per_sec'] * to_bit)) + unit
~^^^^^^^^^^^^^^^^^^^^^^^^^^^
KeyError: 'bytes_sent_rate_per_sec'
---
 pkgs/applications/system/glances/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/system/glances/default.nix b/pkgs/applications/system/glances/default.nix
index b06a83dab70b..9fa8f0777043 100644
--- a/pkgs/applications/system/glances/default.nix
+++ b/pkgs/applications/system/glances/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   buildPythonApplication,
   fetchFromGitHub,
+  fetchpatch,
   isPyPy,
   lib,
   defusedxml,
@@ -35,6 +36,16 @@ buildPythonApplication rec {
     hash = "sha256-8Jm6DE3B7OQkaNwX/KwXMNZHUyvPtln8mJYaD6yzJRM=";
   };
 
+  patches = [
+    # Fixes KeyError: 'bytes_sent_rate_per_sec' traceback on startup
+    # Remove on releases after 4.2.1
+    (fetchpatch {
+      name = "KeyError_bytes_sent_rate_per_sec.patch";
+      url = "https://github.com/nicolargo/glances/commit/07656fd7ff67e4b189aa14ca1645c90a580d72f1.patch";
+      hash = "sha256-laE4pYGiaLqJh1CmGYkVHsFD2/4C5t0PfTLrGPVzvEs=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   # On Darwin this package segfaults due to mismatch of pure and impure
