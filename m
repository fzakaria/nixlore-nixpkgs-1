From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] influxdb: 1.10.7 -> 1.12.0, influxdb2: 2.7.6 -> 2.7.12
Date: Thu, 12 Jun 2025 13:39:45 +0000
Message-ID: <410939.rc2142774650@nixpkgs.nixlore.dev>
In-Reply-To: <410939.patch.3b72abe098aa@nixpkgs.nixlore.dev>
References: <410939@nixpkgs.nixlore.dev> <410939.patch.3b72abe098aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410939#discussion_r2142774650
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
> @@ -37,21 +37,11 @@ let
> [...]
> -        url = "https://github.com/influxdata/flux/commit/68c831c40b396f0274f6a9f97d77707c39970b02.patch";
> -        stripLen = 2;
> -        extraPrefix = "";
> -        excludes = [ ];
> -        hash = "sha256-6LOTgbOCfETNTmshyXgtDZf9y4t/2iqRuVPkz9dYPHc=";
> -      })
> +      # https://github.com/influxdata/flux/pull/5542
>        ./fix-unsigned-char.patch

Now that the PR is merged, we can reference https://github.com/influxdata/flux/commit/6fda6d2bfc01dce3ebefa0266f915bacbdb84776 directly with `fetchpatch` (or is it [`fetchpatch2`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches) now?)
