From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fusion: init at 0.8.9
Date: Tue, 12 Nov 2024 21:24:48 +0000
Message-ID: <353616.rc1838792333@nixpkgs.nixlore.dev>
In-Reply-To: <353616.rc1838534283@nixpkgs.nixlore.dev>
References: <353616@nixpkgs.nixlore.dev> <353616.rc1838534283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353616#discussion_r1838792333
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fusion/package.nix b/pkgs/by-name/fu/fusion/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "0x2E";
> +    repo = "fusion";
> +    rev = "v${version}";
> +    hash = "sha256-nI587lshHlwZMnGGtzkLSaWc8OvY8QfPsdmAR2j+slI=";
> +  };
> +
> +  frontend = buildNpmPackage {

I think you raised this point in another PR before where @Scrumplex brought up the fact that this might need to be easily overridden and so shouldn't be in a let-in. I personally don't really care about this, but if you really care, maybe you should change every instance of this happening in Nixpkgs since I'm far from the first person to do this (even just the specific usage of top-level `frontend = buildNpmPackage` yields 13 hits in my local repo)
