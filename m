From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keybase-gui: 6.2.4 -> 6.4.0
Date: Sun, 03 Nov 2024 01:12:02 +0000
Message-ID: <336886.c2453249106@nixpkgs.nixlore.dev>
In-Reply-To: <336886@nixpkgs.nixlore.dev>
References: <336886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336886#issuecomment-2453249106
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this derivation and it works for me. `NIXOS_OZONE_WL` support would be helpful by the way, i.e.
```patch
@@ -98,7 +98,7 @@ stdenv.mkDerivation rec {
       checkFailed
     fi
 
-    exec $out/share/keybase/Keybase "\$@"
+    exec $out/share/keybase/Keybase \''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}} "\$@"
     EOF
     chmod +x $out/bin/keybase-gui
 ```
