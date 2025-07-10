From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cup-docker{,-noserver}: init at 3.4.0
Date: Thu, 10 Jul 2025 13:07:08 +0000
Message-ID: <412710.rc2197686498@nixpkgs.nixlore.dev>
In-Reply-To: <412710.rc2196283159@nixpkgs.nixlore.dev>
References: <412710@nixpkgs.nixlore.dev> <412710.rc2196283159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412710#discussion_r2197686498
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  version = "3.4.0";
> +  src = fetchFromGitHub {
> +    owner = "sergi0g";
> +    repo = "cup";
> +    tag = "v${version}";
> +    hash = "sha256-ciH3t2L2eJhk1+JXTqEJSuHve8OuVod7AuQ3iFWmKRE=";
> +  };
> +  web = stdenvNoCC.mkDerivation (finalAttrs: {

There is actually a very good reason for this. I had to add a per platform hash due to dependencies being a bit different on every platform (depending on the build platform) which had a tendency to break quite often. I have no way to practically determine the hash for every platform since i don't have a Darwin device at hand.

see the commit history in https://github.com/kuflierl/NUR/commits/main/pkgs/by-name/cu/cup-docker/package.nix especially https://github.com/kuflierl/NUR/commit/813ef8e4663686a4e7e050ede749af45f05bd9ae
