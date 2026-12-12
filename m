From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Sat, 12 Dec 2026 04:01:19 +0000
Message-ID: <578640.rc4896738900@nixpkgs.nixlore.dev>
In-Reply-To: <578640.rc4403505510@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.rc4403505510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4896738900
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/fetchGoModules.nix b/pkgs/build-support/go/fetchGoModules.nix
> @@ -0,0 +1,156 @@
> [...]
> +    deleteVendor ? false,
> +
> +    # Whether to fetch (go mod download) and proxy the vendor directory.
> +    proxyVendor ? false,
> +
> +    nativeBuildInputs ? [ ],
> +
> +    ...

I've thought about it more and I really dislike `derivationArgs` - I think it's quite ugly.... but thank you for the review.

If anyone feels strongly otherwise I could maybe be compelled. Though as I understand it this would be a breaking eval change to out of tree users? (and possibly some in tree?)?
