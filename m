From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 26 Jan 2025 16:32:36 +0000
Message-ID: <369283.rc1929814521@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1929519396@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1929519396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1929814521
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-typst-packages.py b/maintainers/scripts/update-typst-packages.py
> @@ -0,0 +1,213 @@
> [...]
> +    def source_to_nix(cls, package, version):
> +        cmd_template = "nix-build --no-out-link -E '{}'"
> +        cmd = [ "nix-build", "--no-out-link", "-E" ]
> +        nix_template = Template("""\
> +builtins.fetchurl {
> +    url = "$url";
> +    sha256 = "$hash";
> +  }""")

> I looked the docs and I think it is fine here. The doc says under the restricted eval mode, nix will not access any file outside of `nixPath`, which we have to, in our case, bc we are fetching packages from Typst Universe, no matter what fetchers we are using.

I agree with you here.

However, we should still use a fetcher that produces a derivation here instead of a built-in fetcher. The built-in fetcher fetches during evaluation time, which is non-parallel, slow to evaluate, and causes evaluation failure without network connections.
