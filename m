From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ogen: init at 1.4.1
Date: Tue, 10 Sep 2024 14:09:22 +0000
Message-ID: <335762.rc1752059782@nixpkgs.nixlore.dev>
In-Reply-To: <335762.patch.25ff73017d92@nixpkgs.nixlore.dev>
References: <335762@nixpkgs.nixlore.dev> <335762.patch.25ff73017d92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335762#discussion_r1752059782
X-GitHub-Login: Aleksanaa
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

We often override the version string (somewhere, haven't found it), if it's not a constant. example: https://github.com/NixOS/nixpkgs/blob/574d1eac1c200690e27b8eb4e24887f8df7ac27c/pkgs/applications/audio/go-musicfox/default.nix#L31

If we can't, use `substituteInPlace`. Updating patch manually isn't expected. Also patch should have a file name that clearly indicates its role
