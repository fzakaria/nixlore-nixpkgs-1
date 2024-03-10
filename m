From: "Sergey Vlasov" <sigprof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] i3: add test-only deps to buildInputs only when testing is enabled
Date: Sun, 10 Mar 2024 20:17:25 +0000
Message-ID: <294809.patch.081b609aeaa1@nixpkgs.nixlore.dev>
In-Reply-To: <294809@nixpkgs.nixlore.dev>
References: <294809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294809/commits/081b609aeaa187c03ff1bfef49e6a740c770f8fa
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may fix the build on Darwin (the `xvfb-run` package, which is
required only to run the testsuite, is Linux-only since #123097, and the
“proper solution” mentioned in that PR was not implemented).  Apparently
someone cared about building `i3` on Darwin at the time of #6135.
---
 pkgs/applications/window-managers/i3/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
index d655ce07ece8..6438eee19525 100644
--- a/pkgs/applications/window-managers/i3/default.nix
+++ b/pkgs/applications/window-managers/i3/default.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
     libstartup_notification libX11 pcre2 libev yajl xcb-util-cursor perl pango
     perlPackages.AnyEventI3 perlPackages.X11XCB perlPackages.IPCRun
     perlPackages.ExtUtilsPkgConfig perlPackages.InlineC
+  ] ++ lib.optionals doCheck [
     xorgserver xvfb-run xdotool xorg.setxkbmap xorg.xrandr which
   ];
 
