From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scrutiny: init at 0.7.2 (+nix module, tests)
Date: Wed, 21 Feb 2024 09:10:09 +0000
Message-ID: <289934.rc1497144611@nixpkgs.nixlore.dev>
In-Reply-To: <289934.patch.96d9e2a14c5f@nixpkgs.nixlore.dev>
References: <289934@nixpkgs.nixlore.dev> <289934.patch.96d9e2a14c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289934#discussion_r1497144611
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scrutiny-collector/package.nix b/pkgs/by-name/sc/scrutiny-collector/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  buildInputs = [ makeWrapper ];
> +
> +  CGO_ENABLED = 0;
> +
> +  ldflags = [ "-extldflags=-static" ];
> +
> +  tags = [
> +    "netgo"

AFAIK, `netgo` isn't needed here, as `CGO_ENABLED = 0` implies netgo (see CGO_ENABLED sec in https://nixos.org/manual/nixpkgs/unstable/#ssec-go-common-attributes)
