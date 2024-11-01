From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.0.1
Date: Fri, 01 Nov 2024 12:59:48 +0000
Message-ID: <352663.rc1825791873@nixpkgs.nixlore.dev>
In-Reply-To: <352663.patch.3acd82ec7443@nixpkgs.nixlore.dev>
References: <352663@nixpkgs.nixlore.dev> <352663.patch.3acd82ec7443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352663#discussion_r1825791873
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +
> +  # Current nixpkgs version is too outdated
> +  httpx = (
> +    py-pkgs.httpx.overrideAttrs (oldAttrs: rec {
> +      version = "0.27.2";
> +      src = fetchFromGitHub {
> +        owner = "encode";
> +        repo = oldAttrs.pname;

nit: prefer the proper name to disassociate the FOD from the derivation name (which can be subject to change)
