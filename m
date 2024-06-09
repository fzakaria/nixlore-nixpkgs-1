From: "clebs" <clebs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docopts: migrate to buildGoModule
Date: Sun, 09 Jun 2024 20:03:18 +0000
Message-ID: <318612.rc1632381842@nixpkgs.nixlore.dev>
In-Reply-To: <318612.patch.6b01739d3fda@nixpkgs.nixlore.dev>
References: <318612@nixpkgs.nixlore.dev> <318612.patch.6b01739d3fda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318612#discussion_r1632381842
X-GitHub-Login: clebs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docopts/package.nix b/pkgs/by-name/do/docopts/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildGoModule rec {
> +  pname = "docopts";
> +  version = "0.6.4-with-no-mangle-double-dash";
> +
> +  src = fetchFromGitHub {
> +    owner = "docopt";
> +    repo = "docopts";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```

to avoid ambiguity
