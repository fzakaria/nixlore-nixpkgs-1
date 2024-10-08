From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] qt{5,6}: update for the new Darwin SDK
Date: Tue, 08 Oct 2024 21:28:06 +0000
Message-ID: <347216.rc1792531889@nixpkgs.nixlore.dev>
In-Reply-To: <347216.rc1791324817@nixpkgs.nixlore.dev>
References: <347216@nixpkgs.nixlore.dev> <347216.rc1791324817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347216#discussion_r1792531889
X-GitHub-Login: reckenrode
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

Nope. Deleting those would be non-trivial. It requires replacing the qtbase mkspecs patches with different patches to use xcbuild. If someone wants to do that later, that’s fine; but it’s beyond the scope of what I want to do with this PR (which is clean things up and use the new SDK).
