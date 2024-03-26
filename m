From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: init at 0.15.3
Date: Tue, 26 Mar 2024 22:24:10 +0000
Message-ID: <299294.rc1540184102@nixpkgs.nixlore.dev>
In-Reply-To: <299294.rc1540153347@nixpkgs.nixlore.dev>
References: <299294@nixpkgs.nixlore.dev> <299294.rc1540153347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299294#discussion_r1540184102
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/itsycal/default.nix b/pkgs/os-specific/darwin/itsycal/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, unzip
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "itsycal";
> +  version = "0.15.3";
> +
> +  src = fetchurl {

I guess the problem was due to

- `sourceRoot = ".";` (wrong location?)
- `mv Itsycal.app $out/Applications` (nix store is read-only).
