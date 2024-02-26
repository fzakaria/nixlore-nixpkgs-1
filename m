From: "Coutinho de Souza" <dev@onemoresuza.mailer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xdg-utils: add perlPackages.FileMimeInfo to xdg-mime-prologue
Date: Mon, 26 Feb 2024 22:56:15 +0000
Message-ID: <291692.patch.792efd214a2e@nixpkgs.nixlore.dev>
In-Reply-To: <291692@nixpkgs.nixlore.dev>
References: <291692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291692/commits/792efd214a2e6c0a89b08fda2fcc72285b6fdd6e
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The addition of `perlPackages.FileMimeInfo` is needed to support
custom/user only mimetypes as described in the spec mimetypes[0] for
generic environments, since it relies on the `mimetype` program provide
by the mentioned perl package[1].

[0]: https://specifications.freedesktop.org/shared-mime-info-spec/latest/ar01s02.html#s2_layout
[1]: https://gitlab.freedesktop.org/xdg/xdg-utils/-/blob/54b6c1e4da163598c8e903978a29b543f97b0cda/scripts/xdg-mime.in#L131
---
 pkgs/tools/X11/xdg-utils/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
index 451ce3a81b56..2163c0660e18 100644
--- a/pkgs/tools/X11/xdg-utils/default.nix
+++ b/pkgs/tools/X11/xdg-utils/default.nix
@@ -29,7 +29,7 @@ let
 
   # This is still required to work around the eval trickery some scripts do
   commonPrologue = "${writeText "xdg-utils-prologue" ''
-    export PATH=$PATH:${coreutils}/bin
+    export PATH=$PATH:${lib.makeBinPath [ coreutils ]}
   ''}";
 
   solutions = [
@@ -120,7 +120,11 @@ let
         "$KDE_SESSION_VERSION" = true;
         "$KTRADER" = true;
       };
-      prologue = commonPrologue;
+      prologue = "${writeText "xdg-mime-prologue" ''
+        export PERL5LIB=${with perlPackages; makePerlPath [ FileMimeInfo ]}
+        export PATH=$PATH:${lib.makeBinPath [ coreutils perlPackages.FileMimeInfo ]}
+      ''}";
+
     }
 
     {
