From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nlopt: fix build, python3Packages.nlopt: init, nlopt: 2.7.1 -> 2.10.0
Date: Mon, 07 Apr 2025 20:13:32 +0000
Message-ID: <392544.rc2031943673@nixpkgs.nixlore.dev>
In-Reply-To: <392544.patch.43a09052f125@nixpkgs.nixlore.dev>
References: <392544@nixpkgs.nixlore.dev> <392544.patch.43a09052f125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392544#discussion_r2031943673
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nlopt/default.nix b/pkgs/development/libraries/nlopt/default.nix
> @@ -2,50 +2,148 @@
> [...]
> +  version = "2.10.0";
>  
>    src = fetchFromGitHub {
>      owner = "stevengj";
> -    repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-TgieCX7yUdTAEblzXY/gCN0r6F9TVDh4RdNDjQdXZ1o=";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "nlopt";
```
Making src repo dependent on `pname` is discouraged, as this can result in dangerous behavior with overrides.
