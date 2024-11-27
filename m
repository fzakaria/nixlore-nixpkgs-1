From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moneydance: fix GTK crash
Date: Wed, 27 Nov 2024 17:18:34 +0000
Message-ID: <359411.rc1861023939@nixpkgs.nixlore.dev>
In-Reply-To: <359411.patch.ccd13f2bf611@nixpkgs.nixlore.dev>
References: <359411@nixpkgs.nixlore.dev> <359411.patch.ccd13f2bf611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359411#discussion_r1861023939
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -20,36 +21,48 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-wwSb3CuhuXB4I9jq+TpLPbd1k9UzqQbAaZkGKgi+nns=";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [
> +    makeWrapper
> +    wrapGAppsHook3

`(buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })`
