From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: fix aarch64-linux build
Date: Sat, 01 Feb 2025 17:52:07 +0000
Message-ID: <378593.patch.d6d8d84f603b@nixpkgs.nixlore.dev>
In-Reply-To: <378593@nixpkgs.nixlore.dev>
References: <378593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378593/commits/d6d8d84f603bbed4878ebff47f24f0c2546e4f18
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build used to fail on aarch64-linux like this:

       > gyp info spawn args   '-Goutput_dir=.'
       > gyp info spawn args ]
       > Traceback (most recent call last):
       >   File "/build/source/node_modules/node-gyp/gyp/gyp_main.py", line 42, in <module>
       >     import gyp  # noqa: E402
       >     ^^^^^^^^^^
       >   File "/build/source/node_modules/node-gyp/gyp/pylib/gyp/__init__.py", line 9, in <module>
       >     import gyp.input
       >   File "/build/source/node_modules/node-gyp/gyp/pylib/gyp/input.py", line 19, in <module>
       >     from distutils.version import StrictVersion
       > ModuleNotFoundError: No module named 'distutils'
       > gyp ERR! configure error

Looks like `node-gyp` used by Grafana is missing fixes for Python 3.12
(where distutils got dropped).
---
 pkgs/servers/monitoring/grafana/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index c356fe023b58..43a337f4ec69 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -8,7 +8,7 @@
   wire,
   yarn,
   nodejs,
-  python3,
+  python311,
   cacert,
   jq,
   moreutils,
@@ -60,7 +60,7 @@ buildGoModule rec {
       cacert
       jq
       moreutils
-      python3
+      python311
       git
       # @esfx/equatable@npm:1.0.2 fails to build on darwin as it requires `xcbuild`
     ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild.xcbuild ];
@@ -102,7 +102,7 @@ buildGoModule rec {
     jq
     moreutils
     removeReferencesTo
-    python3
+    python311
     faketty
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild.xcbuild ];
 
