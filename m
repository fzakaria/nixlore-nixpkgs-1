From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wine-staging, winePackages.unstable: enable wayland driver build by default
Date: Sat, 20 Jan 2024 10:12:07 +0000
Message-ID: <282290.patch.acb7c0256e56@nixpkgs.nixlore.dev>
In-Reply-To: <282290@nixpkgs.nixlore.dev>
References: <282290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282290/commits/acb7c0256e56089f653e323cfffe21bc4e80743e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change still does not expose wayland driver by default to users and
needs an explicit activation via:

    $ unset DISPLAY
    $ wine reg.exe add HKCU\\Software\\Wine\\Drivers /v Graphics /d x11,wayland

While `wine-staging` support for `wayland` is less mature than
`wine-wayland` fork it's the upstream state where new fixes should go
in.

`wine-staging` can already run simple programs like `winecfg` for me.
---
 pkgs/applications/emulators/wine/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/wine/default.nix b/pkgs/applications/emulators/wine/default.nix
index 06c2b7486cd2..55ddee86f568 100644
--- a/pkgs/applications/emulators/wine/default.nix
+++ b/pkgs/applications/emulators/wine/default.nix
@@ -36,7 +36,8 @@
   sdlSupport ? false,
   usbSupport ? false,
   mingwSupport ? wineRelease != "stable",
-  waylandSupport ? wineRelease == "wayland",
+  # Basic wayland support was upstreamed in wine-8.4.
+  waylandSupport ? lib.elem wineRelease [ "staging" "unstable" "wayland" ],
   x11Support ? stdenv.isLinux,
   embedInstallers ? false, # The Mono and Gecko MSI installers
   moltenvk ? darwin.moltenvk # Allow users to override MoltenVK easily
