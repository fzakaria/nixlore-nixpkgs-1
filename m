From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Fri, 05 Sep 2025 18:34:05 +0000
Message-ID: <371556.c3259376697@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-3259376697
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update @NeverBehave! I tried updating the flake and package to test out the EA for v1.2.5:

- https://github.com/NixOS/nixpkgs/compare/master...ruffsl:pkg-wifiman-3
- 9ea216e32ca17fcc19d5a970b993f265914ef11d

Although I encountered some vague display error:
```
> wifiman-desktop
/run/current-system/sw/bin/xdg-mime: line 863: qtpaths: command not found
Registering deep link
Initializing tray
Found window_stats.json, loading window statistics
Setting window size to 1971x1151 at position (0, 0)
Gdk-Message: 13:20:15.774: Error 71 (Protocol error) dispatching to Wayland display.
> echo $?
1
```
I tried forcing it to use X11, and while it doesn't auto exit, it only results in a blank (frozen?) GTK window:
```
> GDK_BACKEND=x11 wifiman-desktop
Initializing tray
Found window_stats.json, loading window statistics
Setting window size to 2075x1349 at position (0, 0)
Failed to create GBM buffer of size 2075x1349: Invalid argument
> echo $?
0
```
Not sure what else may be needed, as the debian control file between `1.1.3` vs `1.2.5` haven't changed much else:
```diff
--- <1.1.3>
+++ <1.2.5>
@@ -1,9 +1,11 @@
-Package: wi-fiman-desktop
-Version: 1.1.3
+Package: wifiman-desktop
+Version: 1.2.5
 Architecture: amd64
-Installed-Size: 63716
+Installed-Size: 62226
 Maintainer: Ubiquiti, Inc.
 Priority: optional
-Depends: net-tools, iw, resolvconf, libayatana-appindicator3-1, libwebkit2gtk-4.0-37, libgtk-3-0
+Depends: net-tools, iw, resolvconf, libayatana-appindicator3-1, libwebkit2gtk-4.1-0, libgtk-3-0
+Conflicts: wi-fiman-desktop
+Replaces: wi-fiman-desktop
 Description: Wifiman Desktop
  (none)
```
