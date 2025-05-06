From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: use binaryWrapper on darwin
Date: Tue, 06 May 2025 22:42:03 +0000
Message-ID: <404775.patch.b9efd9397cc0@nixpkgs.nixlore.dev>
In-Reply-To: <404775@nixpkgs.nixlore.dev>
References: <404775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404775/commits/b9efd9397cc0e57a36b16a1f481889d6d96be01c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, if shell wrapper is used, a user has to add `bash` to the
list of apps that are allowed to do screen recording for webapps like
Google Meet to work.

I've tested with the binary wrapper, and it's enough to add Firefox app
only to the permissions list for the functionality to work.

On non-Darwin platforms, keep using shell wrapper because it supports
--run, which is needed for native messaging hosts. (These are broken on
Darwin, so it's of no consequence.)

Closes: #404782

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 .../networking/browsers/firefox/wrapper.nix   | 24 ++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index f2e7b430f825..d0d27ec58b27 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -2,7 +2,8 @@
   stdenv,
   lib,
   makeDesktopItem,
-  makeWrapper,
+  makeShellWrapper,
+  makeBinaryWrapper,
   lndir,
   config,
   buildPackages,
@@ -284,11 +285,22 @@ let
         )
       );
 
-      nativeBuildInputs = [
-        makeWrapper
-        lndir
-        jq
-      ];
+      nativeBuildInputs =
+        [
+          lndir
+          jq
+        ]
+        ++ lib.optionals (!isDarwin) [
+          # Use shell wrapper because it supports --run.
+          makeShellWrapper
+        ]
+        ++ lib.optionals isDarwin [
+          # Use binary wrapper because it e.g. allows to avoid granting
+          # permissions for Screen Recording to bash for Google Meets.
+          # Note: we don't care about --run not supported because the wrapper
+          # doesn't support wrapping native messaging hosts at the moment.
+          makeBinaryWrapper
+        ];
       buildInputs = lib.optionals (!isDarwin) [ browser.gtk3 ];
 
       makeWrapperArgs =
