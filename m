From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal-dock: init at 2.2
Date: Mon, 05 Aug 2024 07:41:45 +0000
Message-ID: <332121.rc1703677855@nixpkgs.nixlore.dev>
In-Reply-To: <332121.patch.613cb4e8a553@nixpkgs.nixlore.dev>
References: <332121@nixpkgs.nixlore.dev> <332121.patch.613cb4e8a553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332121#discussion_r1703677855
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crystal-dock/package.nix b/pkgs/by-name/cr/crystal-dock/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "crystal-dock";
> +  version = "2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "dangvd";
> +    repo = "crystal-dock";
> +    rev = "v${version}";
> +    sha256 = "sha256-c5Kae2cZ/DoJ972VT4kQWNUr2cF6Noy3nPIChWok/BA=";

Using `hash` rather than `sha256` provides more flexibility to change the hashing algorithm in the future:
```suggestion
    hash = "sha256-c5Kae2cZ/DoJ972VT4kQWNUr2cF6Noy3nPIChWok/BA=";
```
