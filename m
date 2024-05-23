From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wideriver: init at 1.1.0
Date: Thu, 23 May 2024 02:37:44 +0000
Message-ID: <311935.rc1610890027@nixpkgs.nixlore.dev>
In-Reply-To: <311935.patch.4697088fc0c3@nixpkgs.nixlore.dev>
References: <311935@nixpkgs.nixlore.dev> <311935.patch.4697088fc0c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311935#discussion_r1610890027
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wideriver/package.nix b/pkgs/by-name/wi/wideriver/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "wideriver";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "alex-courtis";
> +    repo = "wideriver";
> +    rev = version;

adding `refs/tags/` removes ambiguity
and use `finalAttrs` to get version
```suggestion
    rev = "refs/tags/${finalAttrs.version}";
```
