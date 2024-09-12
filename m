From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ogen: init at 1.4.1
Date: Thu, 12 Sep 2024 08:31:40 +0000
Message-ID: <335762.rc1756394813@nixpkgs.nixlore.dev>
In-Reply-To: <335762.rc1752059782@nixpkgs.nixlore.dev>
References: <335762@nixpkgs.nixlore.dev> <335762.rc1752059782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335762#discussion_r1756394813
X-GitHub-Login: seanrmurphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/og/ogen/package.nix b/pkgs/by-name/og/ogen/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-aVUCGAVIRv0DFpoIGXyRYBZyQ2URnA0slv9WoKtYK1w=";
> +  };
> +
> +  vendorHash = "sha256-vT67stjOwMwfcYZGcvsk+P0VcunKPaBp8tgZDYufgto=";
> +
> +  patches = [ ./ogen.patch ];

Thanks for the feedback @Aleksanaa - I'm aware of this version string mechanism and have used it before; it doesn't work in this case because the program is designed to pull the versioning stuff from git directly using the go `debug/BuildInfo` mechanism (https://pkg.go.dev/runtime/debug#BuildInfo).

I initially tried to use `substituteInPlace` but I could not find a solution which I thought reasonable - as you can see from the patch, I wanted to replace the string `return "", false` with the version number but this is quite a common string and I thought it more robust to make this change via a patch where line numbers are specified where this could/should happen and also ensure that the substitution only happens once.

I've kept it as a patch for now but happy to discuss further etc.
