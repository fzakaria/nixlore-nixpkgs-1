From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdm: fix shell completions
Date: Mon, 22 Apr 2024 13:00:09 +0000
Message-ID: <303871.rc1574718891@nixpkgs.nixlore.dev>
In-Reply-To: <303871.patch.3f6504010774@nixpkgs.nixlore.dev>
References: <303871@nixpkgs.nixlore.dev> <303871.patch.3f6504010774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303871#discussion_r1574718891
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pdm/default.nix b/pkgs/tools/package-management/pdm/default.nix
> @@ -125,6 +127,9 @@ buildPythonApplication rec {
>  
>      # touches the network
>      "test_find_candidates_from_find_links"
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    # touches the network (pypi.org)
> +    "test_build_with_no_isolation"

How does it fail? It seems to build fine on hydra.
https://hydra.nixos.org/build/256922860
