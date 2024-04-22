From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdm: fix shell completions
Date: Mon, 22 Apr 2024 21:11:55 +0000
Message-ID: <303871.rc1575364007@nixpkgs.nixlore.dev>
In-Reply-To: <303871.rc1574718891@nixpkgs.nixlore.dev>
References: <303871@nixpkgs.nixlore.dev> <303871.rc1574718891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303871#discussion_r1575364007
X-GitHub-Login: maxbrunet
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

It seems something fixed it, it has been building for the past couple days only

https://github.com/NixOS/nixpkgs/assets/32458727/e8cb849c-6662-4ac6-8016-938aab801450

Going to remove this change
