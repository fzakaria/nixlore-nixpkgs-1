From: "sinofp" <sinofp@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sane: Match whole line when disabling backends
Date: Mon, 23 Oct 2023 23:17:07 +0000
Message-ID: <263042.patch.863e5b815711@nixpkgs.nixlore.dev>
In-Reply-To: <263042@nixpkgs.nixlore.dev>
References: <263042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263042/commits/863e5b815711ade98e6134d0d496bbacc39ea84a
X-GitHub-Login: sinofp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current method to disable backends uses substituteInPlace to insert # before every $backend.
The problem is, if you want to disable hp alone, you will also end up disabling hp3500, hp3900, hp4200, hp5400, hp5590, hpljm1005.
What's more, the grep check before substituteInPlace won’t trigger an error if given an invalid backend name that happened to be part of a valid name.

This change added ^ and $ to match the entire line during both checking and substituting.
I replaced substituteInPlace with sed because Bash doesn’t support ^ and $ in pattern substitution.
---
 pkgs/applications/graphics/sane/config.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/sane/config.nix b/pkgs/applications/graphics/sane/config.nix
index 8c7b94faca6c..af82723893fd 100644
--- a/pkgs/applications/graphics/sane/config.nix
+++ b/pkgs/applications/graphics/sane/config.nix
@@ -29,8 +29,8 @@ installSanePath = path: ''
       fi
     '';
     disableBackend = backend: ''
-      grep -q '${backend}' $out/etc/sane.d/dll.conf || { echo '${backend} is not a default plugin in $SANE_CONFIG_DIR/dll.conf'; exit 1; }
-      substituteInPlace $out/etc/sane.d/dll.conf --replace '${backend}' '# ${backend} disabled in nixos config'
+      grep -q '^${backend}$' $out/etc/sane.d/dll.conf || { echo '${backend} is not a default plugin in $SANE_CONFIG_DIR/dll.conf'; exit 1; }
+      sed -i 's|^${backend}$|# ${backend} disabled in nixos config|' $out/etc/sane.d/dll.conf
     '';
 in
 stdenv.mkDerivation {
