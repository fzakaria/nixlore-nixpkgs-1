From: "scarlet-storm" <scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hplip: fix plugin fetch
Date: Fri, 21 Mar 2025 11:57:39 +0000
Message-ID: <391529.rc2007443014@nixpkgs.nixlore.dev>
In-Reply-To: <391529.rc2007441175@nixpkgs.nixlore.dev>
References: <391529@nixpkgs.nixlore.dev> <391529.rc2007441175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391529#discussion_r2007443014
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
> @@ -45,6 +45,10 @@ let
>    plugin = fetchurl {
>      url = "https://developers.hp.com/sites/default/files/${pname}-${version}-plugin.run";
>      hash = "sha256-Hzxr3SVmGoouGBU2VdbwbwKMHZwwjWnI7P13Z6LQxao=";
> +    curlOptsList = [

Also can we make url or plugin derivation as a parameter, so that it can be overridden via build parameters, instead of overrideAttrs ?
