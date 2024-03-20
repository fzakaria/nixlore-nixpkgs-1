From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmrpflash: refactor
Date: Wed, 20 Mar 2024 23:12:56 +0000
Message-ID: <297510.rc1533027886@nixpkgs.nixlore.dev>
In-Reply-To: <297510.patch.e26df6159a32@nixpkgs.nixlore.dev>
References: <297510@nixpkgs.nixlore.dev> <297510.patch.e26df6159a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297510#discussion_r1533027886
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/nmrpflash/default.nix b/pkgs/development/embedded/nmrpflash/default.nix
> @@ -10,10 +10,10 @@ stdenv.mkDerivation rec {
> [...]
>  
>    src = fetchFromGitHub {
> -    owner  = "jclehner";
> -    repo   = "nmrpflash";
> -    rev    = "v${version}";
> -    sha256 = "sha256-gr/7tZYnuXFvfIUh2MmtgSbFoELTomQ4h05y/WFDhjo=";
> +    owner = "jclehner";
> +    repo = pname;

```suggestion
    repo = "nmrpflash";
```

The old pattern is actually preferred: `pname` is rather arbitrary, whereas `repo` is not.
