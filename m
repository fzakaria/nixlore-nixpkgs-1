From: "scarlet-storm" <scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hplip: fix plugin fetch
Date: Fri, 21 Mar 2025 11:56:14 +0000
Message-ID: <391529.rc2007441175@nixpkgs.nixlore.dev>
In-Reply-To: <391529.patch.807067d65d3c@nixpkgs.nixlore.dev>
References: <391529@nixpkgs.nixlore.dev> <391529.patch.807067d65d3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391529#discussion_r2007441175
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

Can we use the mirror provideed by openprinting.org instead of fetching it from HP https://www.openprinting.org/download/printdriver/auxfiles/HP/plugins/ ?
