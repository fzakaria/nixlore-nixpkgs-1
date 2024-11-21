From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pied: init at 0.3.0
Date: Thu, 21 Nov 2024 12:26:17 +0000
Message-ID: <357771.rc1851965456@nixpkgs.nixlore.dev>
In-Reply-To: <357771.patch.b880476e3deb@nixpkgs.nixlore.dev>
References: <357771@nixpkgs.nixlore.dev> <357771.patch.b880476e3deb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357771#discussion_r1851965456
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Elleo";
> +    repo = "pied";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-I2p3GIb54r9r/phbKJsz/cFw1ECdwZ2RnCYVxjsHzg0=";
> +  };
> +
> +  autoPubspecLock = ./pubspec.lock;

This is not permitted in nixpkgs, since it uses IFD behind the scenes.

You should set `pubspecLock` instead of `autoPubspecLock`
See https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/dart.section.md
