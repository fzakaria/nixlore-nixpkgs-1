From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Tue, 28 Jan 2025 03:02:07 +0000
Message-ID: <369283.rc1931457840@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1929519396@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1929519396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1931457840
X-GitHub-Login: cherrypiejam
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

That tracks. Thank for pointing it out. Didn't know that
