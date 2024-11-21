From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pied: init at 0.3.0
Date: Thu, 21 Nov 2024 15:50:39 +0000
Message-ID: <357771.rc1852395442@nixpkgs.nixlore.dev>
In-Reply-To: <357771.rc1851965456@nixpkgs.nixlore.dev>
References: <357771@nixpkgs.nixlore.dev> <357771.rc1851965456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357771#discussion_r1852395442
X-GitHub-Login: genga898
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

It doesn't build when using pubspecLock, I get an error, the project has no `.lock.json` file, hence using the autopubspecLock to get it to build. I'm not sure how to turn the file into a json lockfile.
I copied the `pubspec.lock` to try and minimize the IFD issue
