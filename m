From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ogen: init at 1.4.1
Date: Fri, 13 Sep 2024 07:25:09 +0000
Message-ID: <335762.rc1758324942@nixpkgs.nixlore.dev>
In-Reply-To: <335762.rc1752059782@nixpkgs.nixlore.dev>
References: <335762@nixpkgs.nixlore.dev> <335762.rc1752059782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335762#discussion_r1758324942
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

Another option could prob be to not use `fetchFromGithub` and to use a fetcher which performs a git clone - I know this is perceived as a more expensive operation and hence is generally advised against, but perhaps it's actually the right solution in this case. That would prob obviate the need for the patch and make this simpler - any thoughts @Aleksanaa?
