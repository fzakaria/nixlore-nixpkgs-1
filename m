From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouch: 0.5.1 -> 0.6.1
Date: Mon, 21 Apr 2025 02:58:14 +0000
Message-ID: <399938.rc2051898787@nixpkgs.nixlore.dev>
In-Reply-To: <399938.patch.5187ecc76d79@nixpkgs.nixlore.dev>
References: <399938@nixpkgs.nixlore.dev> <399938.patch.5187ecc76d79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399938#discussion_r2051898787
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/ouch/package.nix b/pkgs/by-name/ou/ouch/package.nix
> @@ -5,43 +5,48 @@
> [...]
> -  cargoHash = "sha256-LBigtb8kYAgPb4X+L0a/mzPLPEUk5aEHigZuI4Y8N+k=";
> +  cargoHash = "sha256-yukwNx0CwVJV5RIXCVxQdjUjgmd4YtKITzzR1NAKZiY=";
>  
>    nativeBuildInputs = [
>      installShellFiles
>      pkg-config
> +    clang
> +    git

I think `git` is only needed for testing: https://github.com/ouch-org/ouch/blob/2b9da1e4414870fa0c87b0bd711a17d165777c0a/tests/integration.rs#L579

You need to add it under `nativeCheckInputs`.
