From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperwork: unbreak
Date: Fri, 19 Jul 2024 01:41:05 +0000
Message-ID: <327214.rc1683660943@nixpkgs.nixlore.dev>
In-Reply-To: <327214.rc1677214879@nixpkgs.nixlore.dev>
References: <327214@nixpkgs.nixlore.dev> <327214.rc1677214879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327214#discussion_r1683660943
X-GitHub-Login: eclairevoyant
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

Technically you can request GH (via support ticket) to garbage-collect, but yes that's still less likely than the PR branch's head changing. And `?full_index=1` ensures the full commit hash is used.
