From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: winbox4: crashes on Wayland du to missing dependencies
Date: Wed, 21 May 2025 22:16:02 +0000
Message-ID: <408853.c2899384286@nixpkgs.nixlore.dev>
In-Reply-To: <408853@nixpkgs.nixlore.dev>
References: <408853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408853#issuecomment-2899384286
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also works:

```
    (winbox4.overrideAttrs (drv:
      {
        buildInputs = drv.buildInputs ++ [ pkgs.makeWrapper ];
        postFixup = ''
          wrapProgram $out/bin/WinBox --set "QT_QPA_PLATFORM" "xcb"
        '';
      }))
```

I may be wrong, but from what I can remember even statically linked qt apps can load platform plugins.
