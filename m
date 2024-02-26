From: "Coutinho de Souza" <dev@onemoresuza.mailer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/79] xdg-utils: add perlPackages.FileMimeInfo to xdg-mime-prologue
Date: Mon, 26 Feb 2024 22:53:45 +0000
Message-ID: <291690.patch.863ba5bfb2ab@nixpkgs.nixlore.dev>
In-Reply-To: <291690@nixpkgs.nixlore.dev>
References: <291690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291690/commits/863ba5bfb2ab39385186d58346fe065825ef38b1
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The addition of `perlPackages.FileMimeInfo` is needed to support
custom/user only mimetypes as described in the spec mimetypes[0], since
it relies it seems to rely on the `mimetype` program provide by the
mentioned perl package.

[0]: https://specifications.freedesktop.org/shared-mime-info-spec/latest/ar01s02.html#s2_layout
---
 pkgs/tools/X11/xdg-utils/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
index 451ce3a81b56..fc9971e986ce 100644
--- a/pkgs/tools/X11/xdg-utils/default.nix
+++ b/pkgs/tools/X11/xdg-utils/default.nix
@@ -120,7 +120,11 @@ let
         "$KDE_SESSION_VERSION" = true;
         "$KTRADER" = true;
       };
-      prologue = commonPrologue;
+      prologue = "${writeText "xdg-mime-prologue" ''
+        export PERL5LIB=${with perlPackages; makePerlPath [ FileMimeInfo ]}
+        export PATH=$PATH:${coreutils}/bin:${perlPackages.FileMimeInfo}/bin
+      ''}";
+
     }
 
     {
