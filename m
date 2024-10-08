From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] qt{5,6}: update for the new Darwin SDK
Date: Tue, 08 Oct 2024 12:25:19 +0000
Message-ID: <347216.rc1791780109@nixpkgs.nixlore.dev>
In-Reply-To: <347216.rc1791326003@nixpkgs.nixlore.dev>
References: <347216@nixpkgs.nixlore.dev> <347216.rc1791326003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347216#discussion_r1791780109
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -257,40 +238,10 @@ qtModule ({
> [...]
> -
> -    openbsm
> -    libunwind
> -  ];
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools.libtool ];
>  
>    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
>      cups

For CUPS? CUPS headers are propagated by the SDK now. I wonder if Chromium is detecting CUPS support due to that.
