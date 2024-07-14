From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperwork: unbreak
Date: Sun, 14 Jul 2024 22:18:52 +0000
Message-ID: <327214.rc1677214879@nixpkgs.nixlore.dev>
In-Reply-To: <327214.patch.e9277a608419@nixpkgs.nixlore.dev>
References: <327214@nixpkgs.nixlore.dev> <327214.patch.e9277a608419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327214#discussion_r1677214879
X-GitHub-Login: emilazy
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

A link to the PR here would be great to have so that people know the provenance of the patch.
