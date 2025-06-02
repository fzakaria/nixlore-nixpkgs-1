From: "keegancsmith" <keegancsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amp-cli: 0.0.1748404992-ga3f78f -> 0.0.1748865683-g71e54e
Date: Mon, 02 Jun 2025 08:52:32 +0000
Message-ID: <411982.rc2120477681@nixpkgs.nixlore.dev>
In-Reply-To: <411982.rc2119564595@nixpkgs.nixlore.dev>
References: <411982@nixpkgs.nixlore.dev> <411982.rc2119564595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411982#discussion_r2120477681
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
> @@ -69,6 +71,10 @@ buildNpmPackage rec {
>    '';
>  
>    passthru.updateScript = ./update.sh;
> +  passthru.tests.version = testers.testVersion {
> +    package = amp-cli;
> +    command = "HOME=$(mktemp -d) amp --version";
> +  };

Thanks! Will test this
