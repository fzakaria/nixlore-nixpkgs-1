From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperwork: unbreak
Date: Tue, 16 Jul 2024 20:22:03 +0000
Message-ID: <327214.rc1680021906@nixpkgs.nixlore.dev>
In-Reply-To: <327214.rc1677214879@nixpkgs.nixlore.dev>
References: <327214@nixpkgs.nixlore.dev> <327214.rc1677214879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327214#discussion_r1680021906
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fabulous/default.nix b/pkgs/development/python-modules/fabulous/default.nix
> @@ -18,7 +19,13 @@ buildPythonPackage rec {
> [...]
>  
> -  patches = [ ./relative_import.patch ];
> +  patches = [
> +    ./relative_import.patch
> +    (fetchpatch2 {
> +      url = "https://github.com/jart/fabulous/commit/5779f2dfbc88fd81b5b5865247913d4775e67959.patch?full_index=1";
> +      hash = "sha256-miWFt4vDpwWhSUgnWDjWUXoibijcDa1c1dDOSkfWoUg=";
> +    })

I'm a bit uneasy with patches witch are not accepted upstream and only in a PR. if you force-push the PR after a review, the link will be broken. I'd rather go with something like https://github.com/NixOS/nixpkgs/pull/327200/files
