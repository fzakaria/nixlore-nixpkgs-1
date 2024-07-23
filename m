From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] digikam: modernize, update, and use Qt 6; libsForQt5.libqtav: drop
Date: Tue, 23 Jul 2024 19:01:33 +0000
Message-ID: <329470.rc1688561690@nixpkgs.nixlore.dev>
In-Reply-To: <329470.rc1688545326@nixpkgs.nixlore.dev>
References: <329470@nixpkgs.nixlore.dev> <329470.rc1688545326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329470#discussion_r1688561690
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
> @@ -1,149 +1,213 @@
> [...]
>  }:
>  
> -stdenv.mkDerivation rec {
> -  pname   = "digikam";
> -  version = "8.3.0";
> +let
> +  # Make sure the correct Darwin SDK is picked up.
> +  inherit (qt6Packages.callPackage ({ stdenv }: stdenv) { }) mkDerivation;

Actually no, because half the stuff this depends on isn’t packaged for Darwin, sadly, so I gave up on making it work there. I can remove it.

Some explanation for the future, though:

`qt6Packages.callPackage` overrides `stdenv`. We can’t use `qt6Packages.callPackage` because this is in `pkgs/by-name`. As far as I can tell, things *happen* to work without it – you just get benign warnings about linking stuff with mismatching deployment target versions – but consider the case where a Qt 6 header starts including something from a system framework that is only present in the 11.0 SDK. In that case, the build would fail if you used the default SDK.

After the Darwin SDK rework this should simplify to `darwin.sdkMinVersion = "11";` inside the `mkDerivation` or similar, so it won’t be this gross forever, at least.
