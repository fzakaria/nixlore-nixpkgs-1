From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma5Packages.kinfocenter: fix with `--inherit-argv0`
Date: Fri, 23 May 2025 17:59:05 +0000
Message-ID: <410245.patch.d3adf2116334@nixpkgs.nixlore.dev>
In-Reply-To: <410245@nixpkgs.nixlore.dev>
References: <410245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410245/commits/d3adf21163342b83acf6845b66c881098924e49d
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This replicates

https://github.com/NixOS/nixpkgs/commit/14001b14fccca18e4ce86af02982c121c8825c6f

for plasma5's kinfocenter.

Background:

`kinfocenter` is just a symlink to `systemsettings`;
`systemsettings` then looks at argv[0] to decide whether
it should show normal system settings, or the info center.
When wrapped with `wrapQtAppsHook`, the wrapper must ensure
the wrapped program inherits its argv[0] for this to work.
That got broken with

https://github.com/NixOS/nixpkgs/commit/7712700b18f5c5f3e390af679fddb2b5afa4a95f

where the wrapping of symlinks got changed in that the symlink
itself is no longer wrapped with `wrapQtApp`
(which calls `wrapProgram`, which adds `--inherit-argv0`);
instead, symlinks are now simply replaced by the wrapper,
created by `makeQtWRapper`
(which calls `makeWrapper`, which doesn't care about argv[0]).

The obvious fix for `kinfocenter` is to add the
`--inherit-argv0` option to `qtWrapperArgs`.
That has already been done for plasma6's `kinfocenter` in

https://github.com/NixOS/nixpkgs/commit/14001b14fccca18e4ce86af02982c121c8825c6f

The commit at hand fixes plasma5's `kinfocenter`.
---
 pkgs/desktops/plasma-5/kinfocenter/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/plasma-5/kinfocenter/default.nix b/pkgs/desktops/plasma-5/kinfocenter/default.nix
index ac9964eb4315..a881e3bad379 100644
--- a/pkgs/desktops/plasma-5/kinfocenter/default.nix
+++ b/pkgs/desktops/plasma-5/kinfocenter/default.nix
@@ -98,6 +98,8 @@ mkDerivation {
     done
   '';
 
+  qtWrapperArgs = [ "--inherit-argv0" ];
+
   # fix wrong symlink of infocenter pointing to a 'systemsettings5' binary in
   # the same directory, while it is actually located in a completely different
   # store path
