From: "l4l4l4l4" <l4l4l4l4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: WebApp crashes whole app
Date: Sat, 13 Sep 2025 06:06:21 +0000
Message-ID: <424868.c3287640951@nixpkgs.nixlore.dev>
In-Reply-To: <424868@nixpkgs.nixlore.dev>
References: <424868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424868#issuecomment-3287640951
X-GitHub-Login: l4l4l4l4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

temporary workaround for ayugram-desktop
```
      ( ayugram-desktop.overrideAttrs (prevAttrs: { #https://github.com/nixos/nixpkgs/issues/424868
          nativeBuildInputs = (prevAttrs.nativeBuildInputs or []) ++ [ pkgs-unstable.makeBinaryWrapper ];

          postFixup = (prevAttrs.postInstall or "") + ''
            wrapProgram $out/bin/AyuGram --set GDK_GL disable
          '';
        })
      )
```
