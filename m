From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: add update script
Date: Mon, 02 Sep 2024 12:43:14 +0000
Message-ID: <327267.rc1740870324@nixpkgs.nixlore.dev>
In-Reply-To: <327267.patch.ef7100c21eba@nixpkgs.nixlore.dev>
References: <327267@nixpkgs.nixlore.dev> <327267.patch.ef7100c21eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327267#discussion_r1740870324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -60,7 +32,9 @@ stdenvNoCC.mkDerivation rec {
>  
>    pname = "osquery";
>  
> -  inherit src version;
> +  version = info.osquery.rev;
> +
> +  src = fetchFromGitHub info.osquery;

I think it would be easier to understand from where things are fetched if only the hash came out of the json and the other parameters would remain in nix.
