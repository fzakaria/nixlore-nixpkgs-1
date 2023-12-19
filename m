From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caido: init at 0.29.2
Date: Tue, 19 Dec 2023 11:16:50 +0000
Message-ID: <270664.c1862572172@nixpkgs.nixlore.dev>
In-Reply-To: <270664@nixpkgs.nixlore.dev>
References: <270664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270664#issuecomment-1862572172
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We experience the issue on plasma, gnome and over x11 forwarding. A workaround, albeit temporary, is warranted.

This package won't be the first:

```
$ rg WEBKIT_DISABLE_COMPOSITING_MODE -B2
nixpkgs/pkgs/applications/audio/soundux/default.nix
131-    # Work around upstream bug https://github.com/Soundux/Soundux/issues/435
132-    wrapProgram "$out/bin/soundux" \
133:      --set WEBKIT_DISABLE_COMPOSITING_MODE 1 \

nixpkgs/pkgs/applications/misc/ulauncher/default.nix
107-     --prefix PATH : "${lib.makeBinPath [ wmctrl ]}"
108-     --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libX11 ]}"
109:     --prefix WEBKIT_DISABLE_COMPOSITING_MODE : "1"

nixpkgs/pkgs/applications/misc/holochain-launcher/default.nix
50-    gappsWrapperArgs+=(
51-      --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
52:      --set WEBKIT_DISABLE_COMPOSITING_MODE 1

nixpkgs/pkgs/tools/networking/gp-saml-gui/default.nix
34-  preFixup = ''
35-    gappsWrapperArgs+=(
36:      --set WEBKIT_DISABLE_COMPOSITING_MODE "1"
```



Please make an issue upstream explaining the issue and link to it in a comment above the workaround. Upstream might be interested in a possible fix is described in https://github.com/Ulauncher/Ulauncher/issues/114#issuecomment-1099714353 ;)
