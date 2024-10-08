From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] qt{5,6}: update for the new Darwin SDK
Date: Tue, 08 Oct 2024 07:13:50 +0000
Message-ID: <347216.rc1791324817@nixpkgs.nixlore.dev>
In-Reply-To: <347216.patch.61d0e51c9c9e@nixpkgs.nixlore.dev>
References: <347216@nixpkgs.nixlore.dev> <347216.patch.61d0e51c9c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347216#discussion_r1791324817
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

This comment seems probably inaccurate now? Though I don’t really know what it meant to begin with.
