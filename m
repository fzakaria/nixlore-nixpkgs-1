From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sat, 25 Jan 2025 10:31:21 +0000
Message-ID: <369283.rc1929519396@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.c47a2a8ac726@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.c47a2a8ac726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1929519396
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

Note that `builtins.fetchurl` is unavailable under restricted evaluation mode.
