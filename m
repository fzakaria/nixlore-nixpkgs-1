From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.linol: 0.6 -> 0.10
Date: Mon, 23 Jun 2025 07:59:28 +0000
Message-ID: <399596.rc2160966838@nixpkgs.nixlore.dev>
In-Reply-To: <399596.rc2160696494@nixpkgs.nixlore.dev>
References: <399596@nixpkgs.nixlore.dev> <399596.rc2160696494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399596#discussion_r2160966838
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/linol/default.nix b/pkgs/development/ocaml-modules/linol/default.nix
> @@ -1,37 +1,43 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/c-cube/linol/releases/download/v${version}/linol-${version}.tbz";
> -    hash = "sha256-MwEisPJdzZN1VRnssotvExNMYOQdffS+Y2B8ZSUDVfo=";
> +  src = fetchFromGitHub {
> +    owner = "c-cube";
> +    repo = "linol";
> +    tag = "v${version}";
> +    hash = "sha256-G/5nTJd+MxPgNObKW2Hmmwn4HejQ81c3f4oVXjpNSZg=";

I don’t remember where I read this but I thought fetchFromGitHub is preferred when fetching sources… And it looks nicer ;)

Functionally, fetching tbz and using the tgz downloaded with fetchFromGitHub makes no difference
