From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] qt{5,6}: update for the new Darwin SDK
Date: Tue, 08 Oct 2024 15:17:27 +0000
Message-ID: <347216.rc1792077542@nixpkgs.nixlore.dev>
In-Reply-To: <347216.rc1791324817@nixpkgs.nixlore.dev>
References: <347216@nixpkgs.nixlore.dev> <347216.rc1791324817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347216#discussion_r1792077542
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -257,40 +238,10 @@ qtModule ({
> [...]
> -    CoreML
> -    OpenDirectory
> -    Accelerate
> -
> -    openbsm
> -    libunwind
> -  ];
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools.libtool ];

Ah, I meant this comment that I don’t really understand:
```nix
  # FIXME These dependencies shouldn't be needed but can't find a way
  # around it. Chromium pulls this in while bootstrapping GN.
```
