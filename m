From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irccat: 0.4.8 -> 0.4.11
Date: Sat, 17 May 2025 10:24:57 +0000
Message-ID: <407358.rc2094086106@nixpkgs.nixlore.dev>
In-Reply-To: <407358.patch.008c1f714b58@nixpkgs.nixlore.dev>
References: <407358@nixpkgs.nixlore.dev> <407358.patch.008c1f714b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407358#discussion_r2094086106
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/irccat/package.nix b/pkgs/by-name/ir/irccat/package.nix
> @@ -2,26 +2,37 @@
> [...]
>    };
>  
> -  vendorHash = "sha256-IRXyM000ZDiLPHX20lXlx00tkCzBe5PqvdgXAvm0EAw=";
> +  patches = [
> +    # predeclared any requires go1.18 or later (-lang was set to go1.16; check go.mod)
> +    # https://github.com/irccloud/irccat/pull/38
> +    (fetchpatch {
> +      url = "https://github.com/irccloud/irccat/pull/38/commits/6bbe6e5762e93080f916a87a93aaeb90ec5fe12c.patch";

Not a stable URL. Needs to be vendored as documented in pkgs/README.md.
