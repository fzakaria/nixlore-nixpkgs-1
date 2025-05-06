From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: explain why we use shell wrapper
Date: Tue, 06 May 2025 23:30:47 +0000
Message-ID: <404788.patch.e7c281235d96@nixpkgs.nixlore.dev>
In-Reply-To: <404788@nixpkgs.nixlore.dev>
References: <404788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404788/commits/e7c281235d9642d3e1537e9c523feb2f9806b396
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binary wrapper doesn't support --run at the moment.

See: https://github.com/NixOS/nixpkgs/issues/404782
See: https://github.com/NixOS/nixpkgs/issues/404784

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index f2e7b430f825..a3e73b8d0bc2 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   makeDesktopItem,
-  makeWrapper,
+  makeShellWrapper, # don't switch to makeBinaryWrapper until it supports all flags used, e.g. --run
   lndir,
   config,
   buildPackages,
@@ -285,7 +285,7 @@ let
       );
 
       nativeBuildInputs = [
-        makeWrapper
+        makeShellWrapper
         lndir
         jq
       ];
