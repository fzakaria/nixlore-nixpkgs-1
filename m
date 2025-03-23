From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozlz4: init -> 0.1.0
Date: Sun, 23 Mar 2025 01:42:09 +0000
Message-ID: <391951.rc2008989427@nixpkgs.nixlore.dev>
In-Reply-To: <391951.patch.19b937b6fe2d@nixpkgs.nixlore.dev>
References: <391951@nixpkgs.nixlore.dev> <391951.patch.19b937b6fe2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391951#discussion_r2008989427
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mozlz4/package.nix b/pkgs/by-name/mo/mozlz4/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "mozlz4";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jusw85";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-faoFvDvqCr0EPsqlQvHZpd74b5pzYhtkJ6gXebwEm/w=";

```suggestion
    repo = "mozlz4";
    tag = "v${version}";
    hash = "sha256-faoFvDvqCr0EPsqlQvHZpd74b5pzYhtkJ6gXebwEm/w=";
```
Use of pname like this is an antipattern and bad practice as it breaks overrides.
