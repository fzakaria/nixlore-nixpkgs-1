From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdm: fix shell completions
Date: Sun, 28 Apr 2024 02:11:25 +0000
Message-ID: <303871.rc1581997406@nixpkgs.nixlore.dev>
In-Reply-To: <303871.rc1574718891@nixpkgs.nixlore.dev>
References: <303871@nixpkgs.nixlore.dev> <303871.rc1574718891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303871#discussion_r1581997406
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

Looking at the history, it has never failed on CI. It's weird that it fails locally.
