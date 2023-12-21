From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigerbeetle: init at 0.14.171
Date: Thu, 21 Dec 2023 14:32:00 +0000
Message-ID: <275556.rc1434149371@nixpkgs.nixlore.dev>
In-Reply-To: <275556.rc1434136234@nixpkgs.nixlore.dev>
References: <275556@nixpkgs.nixlore.dev> <275556.rc1434136234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275556#discussion_r1434149371
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigerbeetle/package.nix b/pkgs/by-name/ti/tigerbeetle/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "0.14.171";
> +
> +  src = fetchFromGitHub {
> +    owner = "tigerbeetle";
> +    repo = "tigerbeetle";
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-llcAR1xWNhbG27ph757ivK1ReU0RYB7amiZzkFchGGY=";
> +    leaveDotGit = true;

Thank you for the review, that makes total sense now that I think about it. tigerbeetle's build process wants to figure out a git commit to include in the binary purely for debugging purposes, and `leaveDotGit` was my attempt to play nice with it.
I'm now forcing the commit to be a string of zeroes, since I don't really want to introduce too much maintenance overhead with a custom updater script.

I'm resolving this, feel free to reopen with another comment if you'd like to see any other change.
